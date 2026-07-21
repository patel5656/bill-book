const csvParser = require('csv-parser');
const stream = require('stream');
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

exports.handleGeneralImport = async (req, res) => {
  try {
    const companyId = req.user.companyId;
    
    if (!req.file) {
      return res.status(400).json({ success: false, message: 'No file uploaded or file exceeds 5MB limit.' });
    }

    let { selectedTypes } = req.body;
    if (typeof selectedTypes === 'string') {
      try {
        selectedTypes = JSON.parse(selectedTypes);
      } catch(e) {
        selectedTypes = selectedTypes.split(',');
      }
    }
    
    if (!selectedTypes || selectedTypes.length === 0) {
      return res.status(400).json({ success: false, message: 'Please select at least one import type.' });
    }

    const results = [];
    const bufferStream = new stream.PassThrough();
    bufferStream.end(req.file.buffer);

    bufferStream
      .pipe(csvParser())
      .on('data', (data) => results.push(data))
      .on('end', async () => {
        let importedCount = 0;

        try {
          if (selectedTypes.includes('Master')) {
             const customersToInsert = results.filter(r => r.name || r.Name).map(r => ({
               name: r.name || r.Name,
               phone: r.phone || r.Phone || null,
               companyId
             }));
             
             if (customersToInsert.length > 0) {
               const res = await prisma.customer.createMany({
                 data: customersToInsert,
                 skipDuplicates: true
               });
               importedCount += res.count;
             }
          }

          if (selectedTypes.includes('Product Master')) {
             const productsToInsert = results.filter(r => (r.name || r.Name) && (r.sku || r.SKU)).map(r => ({
               name: r.name || r.Name,
               sku: r.sku || r.SKU,
               price: parseFloat(r.price || r.Price || 0),
               stock: parseInt(r.stock || r.Stock || 0),
               companyId
             }));

             if (productsToInsert.length > 0) {
               const res = await prisma.product.createMany({
                 data: productsToInsert,
                 skipDuplicates: true
               });
               importedCount += res.count;
             }
          }

          res.json({
            success: true,
            message: `Successfully processed file.`,
            importedCount
          });

        } catch (dbError) {
          console.error("DB Error in import:", dbError);
          res.status(500).json({ success: false, message: 'Database error during import.', error: dbError.message });
        }
      })
      .on('error', (err) => {
        res.status(500).json({ success: false, message: 'Error parsing CSV file.' });
      });

  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, message: 'Server error during import.' });
  }
};
