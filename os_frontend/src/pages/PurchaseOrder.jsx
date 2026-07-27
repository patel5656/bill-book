import React, { useState, useRef, useEffect } from 'react';
import { useNavigate, useLocation } from 'react-router-dom';
import apiClient from '../api/apiClient';
import { 
  X, 
  Search, 
  Calendar, 
  DownloadCloud, 
  RefreshCw,
  PlusSquare,
  Edit,
  Check,
  Printer,
  ChevronDown,
  PlusCircle,
  Grip,
  PauseCircle,
  Plus,
  Filter,
  Settings,
  SlidersHorizontal
} from 'lucide-react';
import { cn } from '../utils';
import { ImportInvoiceAIModal } from '../components/ImportInvoiceAIModal';
import { ProductSelectDropdown } from '../components/ProductSelectDropdown';
import { ItemMasterModal } from '../components/ItemMasterModal';
import { SupplierSelectDropdown } from '../components/SupplierSelectDropdown';
import { PartyMasterModal } from '../components/PartyMasterModal';
import { useSettings } from '../context/SettingsContext';

// Inline Youtube SVG to avoid lucide-react export issues
const YoutubeIcon = ({ className }) => (
  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" className={className}>
    <path d="M21.582,6.186c-0.23-0.86-0.908-1.538-1.768-1.768C18.254,4,12,4,12,4S5.746,4,4.186,4.418 c-0.86,0.23-1.538,0.908-1.768,1.768C2,7.746,2,12,2,12s0,4.254,0.418,5.814c0.23,0.86,0.908,1.538,1.768,1.768 C5.746,20,12,20,12,20s6.254,0,7.814-0.418c0.861-0.23,1.538-0.908,1.768-1.768C22,16.254,22,12,22,12S22,7.746,21.582,6.186z M10,15.464V8.536L16,12L10,15.464z" />
  </svg>
);

export function PurchaseOrder() {
  const { settings } = useSettings();
  const navigate = useNavigate();
  const location = useLocation();
  
  const pageTitle = 'Purchase Order';

  const [customers, setCustomers] = useState([]);
  const [products, setProducts] = useState([]);
  const [selectedCustomerId, setSelectedCustomerId] = useState('');
  const [selectedProductId, setSelectedProductId] = useState('');
  const [paymentMode, setPaymentMode] = useState('Credit');
  const [showConvertDropdown, setShowConvertDropdown] = useState(false);
  const [dateFilter, setDateFilter] = useState('Today');

  const [isSupplierModalOpen, setIsSupplierModalOpen] = useState(false);
  const [editingSupplier, setEditingSupplier] = useState(null);

  const [isProductModalOpen, setIsProductModalOpen] = useState(false);
  const [editingProduct, setEditingProduct] = useState(null);

  useEffect(() => {
    fetchCustomers();
    fetchProducts();
  }, []);

  const fetchProducts = async () => {
    try {
      const res = await apiClient.get('/products');
      if (res.data.success) {
        setProducts(res.data.data);
      }
    } catch (error) {
      console.error(error);
    }
  };

  const fetchCustomers = async () => {
    try {
      const res = await apiClient.get('/customers?type=COMPANY');
      if (res.data.success) {
        setCustomers(res.data.data);
      }
    } catch (error) {
      console.error(error);
    }
  };

  const handleDeleteSupplier = async (supplierId) => {
    if (!window.confirm("Are you sure you want to delete this supplier?")) return;
    try {
      await apiClient.delete(`/customers/${supplierId}`);
      if (selectedCustomerId === supplierId) {
        setSelectedCustomerId("");
      }
      fetchCustomers();
    } catch (error) {
      alert(error.response?.data?.message || "Failed to delete supplier.");
    }
  };

  const handleSaveSupplier = async (updatedSupplier) => {
    try {
      if (updatedSupplier.id) {
        await apiClient.put(`/customers/${updatedSupplier.id}`, updatedSupplier);
      } else {
        const res = await apiClient.post(`/customers`, updatedSupplier);
        if (res.data && res.data.data && res.data.data.id) {
           setSelectedCustomerId(res.data.data.id);
        }
      }
      setIsSupplierModalOpen(false);
      setEditingSupplier(null);
      fetchCustomers();
    } catch (error) {
      alert(error.response?.data?.message || "Failed to save supplier.");
    }
  };

  const handleDeleteProduct = async (productId) => {
    if (!window.confirm("Are you sure you want to delete this product?")) return;
    try {
      await apiClient.delete(`/products/${productId}`);
      if (selectedProductId === productId) {
        setSelectedProductId("");
      }
      fetchProducts();
    } catch (error) {
      alert(error.response?.data?.message || "Failed to delete product.");
    }
  };

  function getCalculatedQty() {
    const product = products.find(p => p.id === parseInt(selectedProductId));
    const rate = product?.conversionRate || 1;
    const priQty = settings?.primaryOpeningQty ? (Number(primaryOpeningQty) || 0) : 0;
    const secQty = settings?.secOpeningQty ? (Number(secOpeningQty) || 0) : 0;
    const isPriEmpty = primaryOpeningQty === undefined || primaryOpeningQty === "";
    const isSecEmpty = secOpeningQty === undefined || secOpeningQty === "";

    if ((!settings?.primaryOpeningQty || isPriEmpty) && (!settings?.secOpeningQty || isSecEmpty)) {
      return Number(qty) || 0;
    } else {
      if (product?.baseUnit && product?.salesUnit && rate > 1) {
        return priQty * rate + secQty;
      } else {
        return settings?.primaryOpeningQty ? priQty : secQty;
      }
    }
  }

  const handleSave = async () => {
    if (!selectedCustomerId) return alert('Please select a supplier/customer.');
    if (!selectedProductId) return alert('Please select a product.');
    if (getCalculatedQty() <= 0) return alert('Please enter valid quantity.');

    const payload = {
      customerId: selectedCustomerId,
      date: invoiceDate,
      paymentMode,
      remark: 'Purchase Order',
      subTotal: baseAmount,
      totalDiscount: totalDiscAmount,
      freightCharges: 0,
      totalAmount: finalAmount,
      items: [{
        productId: parseInt(selectedProductId),
        quantity: getCalculatedQty(),
        freeQty: Number(freeQty) || 0,
        price: Number(price) || 0,
        discount1: Number(d1Amt) || 0,
        discount2: Number(d2Amt) || 0,
        amount: Number(finalAmount) || 0,
        mrp: Number(mrp) || 0,
        batchNo: batchNo || '',
        mfgDate: mfgDate || '',
        expDate: expDate || '',
        imei: imei || '',
      }]
    };

    try {
      await apiClient.post('/inventory/PURCHASE_ORDER', payload);
      alert('Purchase Order Saved Successfully!');
      navigate('/admin/invoice-details/company_purchase_order');
    } catch (error) {
      console.error(error);
      const errMsg = error?.response?.data?.error || error?.response?.data?.message || 'Failed to save Purchase Order.';
      alert(errMsg);
    }
  };

  const handleHoldInvoice = async (note) => {
    if (!selectedCustomerId) return alert('Please select a supplier/customer before holding.');

    // Build items array - only include if product is selected and getCalculatedQty() > 0
    const items = [];
    if (selectedProductId && getCalculatedQty() > 0) {
      items.push({
        productId: parseInt(selectedProductId),
        quantity: getCalculatedQty(),
        freeQty: Number(freeQty) || 0,
        price: Number(price) || 0,
        discount1: Number(d1Amt) || 0,
        discount2: Number(d2Amt) || 0,
        amount: Number(finalAmount) || 0,
        mrp: Number(mrp) || 0,
        batchNo: batchNo || '',
        mfgDate: mfgDate || '',
        expDate: expDate || '',
        imei: imei || '',
      });
    }

    if (items.length === 0) return alert('Please add at least one product before holding.');

    const payload = {
      customerId: selectedCustomerId,
      date: invoiceDate,
      paymentMode,
      remark: note || 'Purchase Order',
      status: 'HOLD',
      subTotal: baseAmount,
      totalDiscount: totalDiscAmount,
      freightCharges: 0,
      totalAmount: finalAmount,
      items,
    };

    try {
      await apiClient.post('/inventory/PURCHASE_ORDER', payload);
      const custName = customers.find(c => c.id === parseInt(selectedCustomerId))?.name;
      setHoldSuccessMsgs(prev => [...prev, `Hold: ${custName || 'Supplier'}`]);
      
      // Reset form
      setSelectedCustomerId('');
      setSelectedProductId('');
      setQty(1);
      setFreeQty(0);
      setMrp(0);
      setPrice(0);
      setUnit('Units');
      setDisc1(0);
      setDisc2(0);
      setProductCode('');
      setBrandName('');
      setBatchNo('');
      setMfgDate('');
      setExpDate('');
      setPrimaryOpeningQty('');
      setSecOpeningQty('');
      setHsn('');
      setGstRate('');
      setPurchasePrice('');
      setImei('');

    } catch (error) {
      console.error(error);
      const errMsg = error?.response?.data?.error || error?.response?.data?.message || 'Failed to hold Purchase Order.';
      alert(errMsg);
    }
  };

  const [isImportModalOpen, setIsImportModalOpen] = useState(false);
  const [holdSuccessMsgs, setHoldSuccessMsgs] = useState([]);

  const [productSearchMode, setProductSearchMode] = useState('Product Name');
  const searchModes = ['Product Name', 'Product Code', 'Barcode', 'Batch No'];
  const handleToggleSearchMode = () => {
    const currentIndex = searchModes.indexOf(productSearchMode);
    const nextIndex = (currentIndex + 1) % searchModes.length;
    setProductSearchMode(searchModes[nextIndex]);
  };

  const [productCode, setProductCode] = useState('');
  const [brandName, setBrandName] = useState('');
  const [batchNo, setBatchNo] = useState('');
  const [mfgDate, setMfgDate] = useState('');
  const [expDate, setExpDate] = useState('');
  const [isBatchModalOpen, setIsBatchModalOpen] = useState(false);
  const [activeBatchDropdownOpen, setActiveBatchDropdownOpen] = useState(false);
  const [tempBatchData, setTempBatchData] = useState({ batchNo: '', expDate: '', mfgDate: '' });
  
  // Batch Settings
  const [batchSettings, setBatchSettings] = useState({
    dateFormat: 'DD/MM/YYYY', 
    showExpiry: true,
    showMfg: true,
  });
  const [isBatchSettingsOpen, setIsBatchSettingsOpen] = useState(false);
  const [primaryOpeningQty, setPrimaryOpeningQty] = useState('');
  const [pUnit, setPUnit] = useState('');
  const [secOpeningQty, setSecOpeningQty] = useState('');
  const [sUnit, setSUnit] = useState('');
  const [hsn, setHsn] = useState('');
  const [gstRate, setGstRate] = useState('');
  const [purchasePrice, setPurchasePrice] = useState('');
  const [imei, setImei] = useState('');

  const handleProductSelect = (productId) => {
    setSelectedProductId(productId);
    if (!productId) {
      setMrp(0);
      setPrice(0);
      setQty(1);
      setDisc1(0);
      setUnit('Units');
      
      setProductCode('');
      setBatchNo('');
      setMfgDate('');
      setExpDate('');
      setPrimaryOpeningQty('');
      setPUnit('');
      setSecOpeningQty('');
      setSUnit('');
      setHsn('');
      setGstRate('');
      setPurchasePrice('');
      setDisc2(0);
      setImei('');
      return;
    }
    const product = products.find(p => p.id === parseInt(productId));
    if (product) {
      setMrp(product.mrp || 0);
      setPrice(product.purchasePrice || product.price || 0);
      setUnit(product.baseUnit || 'Units');
      setQty(1);
      setDisc1(0);
      
      setProductCode(product.code || '');
      setBatchNo(product.batchNo || '');
      setExpDate('');
      setPrimaryOpeningQty(1);
      setPUnit(product.baseUnit || product.purchaseUnit || '');
      setSecOpeningQty(1);
      setSUnit(product.salesUnit || '');
      setHsn(product.hsnCode || '');
      setGstRate(product.tax || 0);
      setPurchasePrice(product.purchasePrice || 0);
      setDisc2(0);
      setImei('');
    }
  };

  const [invoiceDate, setInvoiceDate] = useState(new Date().toISOString().split('T')[0]);
  const dateInputRef = useRef(null);

  const formatDisplayDate = (dateString) => {
    if (!dateString) return "";
    const d = new Date(dateString);
    if (isNaN(d.getTime())) return dateString;
    return d.toLocaleDateString('en-GB', { day: '2-digit', month: '2-digit', year: 'numeric' }).replace(/\//g, '-');
  };

  // Interactive Live Calculation State
  const [qty, setQty] = useState(1);
  const [freeQty, setFreeQty] = useState(0);
  const [mrp, setMrp] = useState(0);
  const [price, setPrice] = useState(0);
  const [unit, setUnit] = useState('Units');
  
  const [disc1, setDisc1] = useState(0);
  const [disc1Type, setDisc1Type] = useState('%');
  
  const [disc2, setDisc2] = useState(0);
  const [disc2Type, setDisc2Type] = useState('%');

  // Calculation Logic
  const calculatedQty = getCalculatedQty();
  const baseAmount = calculatedQty * (price || 0);
  
  // Disc 1 Applied on Base Amount
  let d1Amt = 0;
  if (disc1Type === '%') {
    d1Amt = baseAmount * ((disc1 || 0) / 100);
  } else {
    d1Amt = (disc1 || 0);
  }
  const amountAfterD1 = Math.max(0, baseAmount - d1Amt);

  // Disc 2 Applied on Remaining Amount
  let d2Amt = 0;
  if (disc2Type === '%') {
    d2Amt = amountAfterD1 * ((disc2 || 0) / 100);
  } else {
    d2Amt = (disc2 || 0);
  }
  
  const finalAmount = Math.max(0, amountAfterD1 - d2Amt);
  const totalDiscAmount = d1Amt + d2Amt;
  const totalQty = (qty || 0) + (freeQty || 0);

  // For summary display percentage roughly
  const effectiveDiscPercent = baseAmount > 0 ? ((totalDiscAmount / baseAmount) * 100).toFixed(2) : 0;

  const allColumnIds = [
    'sno', 'productCode', 'brand', 'product', 'batch',
    'primaryOpeningQty', 'pUnit', 'secOpeningQty', 'sUnit', 'hsn', 'gst', 'freeQty', 'mrp',
    'purchasePrice', 'price', 'disc1', 'disc2', 'imei', 'amount', 'action'
  ];

  const colVisible = {
    sno: true, productCode: settings.showProductCode, brand: settings.showCompany,
    product: true, batch: settings.showBatchNo, 
    primaryOpeningQty: settings.primaryOpeningQty, pUnit: settings.pUnit, secOpeningQty: settings.secOpeningQty, sUnit: settings.sUnit,
    hsn: settings.showHSN, gst: settings.showGST, freeQty: settings.showFreeQty,
    mrp: settings.showMRP,
    purchasePrice: settings.showPurchasePrice, price: true,
    disc1: settings.showDiscount, disc2: settings.showDiscount2,
    imei: settings.showIMEI, amount: true, action: true
  };

  const colWidths = {
    sno: '40px', productCode: '90px', brand: '130px', product: 'minmax(200px, 1fr)', batch: '90px', 
    primaryOpeningQty: '100px', pUnit: '70px', secOpeningQty: '100px', sUnit: '70px',
    hsn: '80px', gst: '80px', freeQty: '80px',
    mrp: '80px', purchasePrice: '90px',
    price: '100px', disc1: '110px', disc2: '110px', imei: '120px', amount: '100px', action: '80px'
  };

  const gridTemplateColumns = allColumnIds.filter(id => colVisible[id]).map(id => colWidths[id]).join(' ');
  const minGridWidth = allColumnIds.filter(id => colVisible[id]).reduce((sum, id) => {
    let width = colWidths[id];
    if (width.startsWith('minmax')) return sum + parseInt(width.match(/\d+/)[0]);
    if (width.endsWith('px')) return sum + parseInt(width);
    return sum;
  }, 0);

  return (
    <>
    <div className="bg-[#f4f6f9] min-h-[calc(100vh-45px)] flex flex-col relative pb-12">
      <div className="bg-white m-3 mt-0 shadow-sm border border-gray-200 flex-1 flex flex-col">
        
        {/* Top Header */}
        <div className="bg-[#4F46E5] flex items-center justify-between px-3 py-1.5">
          <h2 className="text-white font-medium text-[15px]">{pageTitle}</h2>
          
          <div className="flex flex-wrap items-center gap-3">
            <div className="flex flex-wrap items-center gap-1.5">
              <span className="text-white text-[13px] font-bold">Credit</span>
              <div className="w-[28px] h-[16px] bg-[#117a8b] rounded-full relative cursor-pointer border border-[#148ea1]">
                <div className="w-[12px] h-[12px] bg-[#4F46E5] rounded-full absolute top-[1px] right-[1px]"></div>
              </div>
              <span className="text-white text-[13px] font-bold">Cash</span>
            </div>
            
            <button className="bg-white p-1 rounded-sm shadow-sm">
              <YoutubeIcon className="w-4 h-4 text-[#ff0000]" />
            </button>
            <button className="bg-[#ffc107] p-1 rounded-sm shadow-sm">
              <RefreshCw className="w-4 h-4 text-white" strokeWidth={3} />
            </button>
            <button 
              onClick={() => navigate('/dashboard')}
              className="bg-[#dc3545] p-1 rounded-sm shadow-sm hover:bg-[#c82333] transition-colors"
            >
              <X className="w-4 h-4 text-white font-bold" strokeWidth={4} />
            </button>
          </div>
        </div>

        {/* Top Form Controls */}
        <div className="p-3 border-b border-gray-200 grid grid-cols-1 md:grid-cols-2 gap-4">
          <div className="flex flex-col gap-2">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <label className="text-[13px] font-bold text-gray-800">Company Name</label>
                {holdSuccessMsgs.map((msg, idx) => (
                  <div key={idx} className="flex items-center gap-1 bg-green-50 text-green-700 px-2 py-0.5 rounded-[3px] border border-green-200">
                    <span className="text-[12px] font-bold">{msg}</span>
                    <button onClick={(e) => { 
                      e.preventDefault(); 
                      setHoldSuccessMsgs(prev => prev.filter((_, i) => i !== idx)); 
                    }} className="hover:text-green-900 transition-colors cursor-pointer">
                      <X className="w-3.5 h-3.5" strokeWidth={3} />
                    </button>
                  </div>
                ))}
              </div>
              <span className="text-[13px] font-bold text-[#dc3545] invisible md:visible absolute md:static left-1/2 -translate-x-1/2 top-4">Due Amount : 0</span>
            </div>
            <div className="flex flex-wrap items-center gap-2">
              <div className="flex-1 flex items-center h-[32px]">
                <SupplierSelectDropdown
                  suppliers={customers}
                  value={selectedCustomerId}
                  onChange={(val) => {
                    setSelectedCustomerId(val);
                  }}
                  onEdit={(s) => {
                    setEditingSupplier(s);
                    setIsSupplierModalOpen(true);
                  }}
                  onDelete={handleDeleteSupplier}
                />
              </div>
              <button title="Click here to view the Latest invoice of the selected party" onClick={() => alert("Click here to view the Latest invoice of the selected party")} className="bg-[#17a2b8] hover:bg-[#138496] text-white px-2.5 py-1.5 rounded-[3px] flex items-center justify-center shadow-sm h-[32px] transition-colors">
                <Search className="w-4 h-4" strokeWidth={3} />
              </button>
              <button 
                onClick={() => handleHoldInvoice()}
                className="bg-[#6c757d] hover:bg-[#5a6268] text-white px-3 py-1.5 rounded-[3px] text-[13px] font-bold shadow-sm flex items-center gap-1.5 transition-colors"
              >
                <PauseCircle className="w-3.5 h-3.5" /> Hold
              </button>
              <button 
                onClick={() => setIsImportModalOpen(true)}
                className="bg-[#28a745] hover:bg-[#218838] text-white px-3 py-1.5 rounded-[3px] text-[13px] font-bold shadow-sm flex items-center gap-1.5 transition-colors"
              >
                <DownloadCloud className="w-4 h-4" /> Import Invoice (AI)
              </button>
            </div>
          </div>
          
          <div className="flex flex-col items-end justify-center gap-3">
             <div className="flex items-center justify-end w-full sm:max-w-[320px]">
               <label className="text-[13px] font-bold text-gray-800 w-[80px] text-right mr-2">Invoice No :</label>
               <div className="flex-1 flex items-center">
                 <input 
                   type="text" 
                   disabled
                   placeholder="(AUTO GENRATED)"
                   className="w-full min-w-0 border border-gray-300 border-r-0 rounded-l-[3px] px-3 py-1 text-[13px] bg-white text-gray-400"
                 />
                 <button className="bg-[#4F46E5] text-white px-3 py-1 border border-[#4F46E5] rounded-r-[3px]">
                   <Search className="w-4 h-4" />
                 </button>
               </div>
             </div>
             <div className="flex flex-col items-end w-full sm:max-w-[320px]">
               <div className="flex items-center gap-2 mb-1 mr-1">
                 <span className="text-[13px] font-bold text-gray-800">Date</span>
                 <span className="text-[12px] font-medium text-blue-500">({formatDisplayDate(invoiceDate)})</span>
               </div>
               <div className="flex flex-wrap items-center gap-2 justify-end w-full">
                 <select 
                   value={dateFilter}
                   onChange={(e) => setDateFilter(e.target.value)}
                   className="border border-gray-300 rounded-[3px] px-3 py-1 text-[13px] outline-none text-gray-800 bg-white shadow-sm min-w-[130px] cursor-pointer"
                 >
                   <option>Today</option>
                   <option>Yesterday</option>
                   <option>Last 7 Days</option>
                   <option>Last 30 Days</option>
                   <option>Last Month</option>
                   <option>This Month</option>
                   <option>Custom Range</option>
                 </select>
                 <button className="flex items-center gap-1 bg-[#007bff] hover:bg-[#0069d9] text-white px-3 py-1 rounded-[3px] text-[13px] font-medium transition-colors shadow-sm whitespace-nowrap">
                   <Search className="w-4 h-4" /> Search
                 </button>
                 <button className="bg-[#6c757d] hover:bg-[#5a6268] text-white p-1 rounded-[3px] transition-colors shadow-sm">
                   <SlidersHorizontal className="w-4 h-4" />
                 </button>
               </div>
             </div>
          </div>
        </div>

        {/* Data Table */}
        <div className="flex-1 min-h-[300px] overflow-x-auto">
          <div style={{ minWidth: `max(100%, ${Math.max(1000, minGridWidth)}px)` }} className="w-fit">
            {/* Table Header */}
            <div style={{ gridTemplateColumns }} className="bg-[#343a40] text-white grid text-center border-b border-gray-600">
              <div className="border-r border-gray-600 py-2 text-[12px] font-bold leading-tight flex flex-col justify-center hover:bg-gray-700 transition-colors">S.NO.</div>
              {settings.showProductCode && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">P.CODE</div>}
              {settings.showCompany && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">BRAND NAME</div>}
              <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col justify-center min-w-0 relative">
                <div className="flex items-center justify-center gap-2 w-full px-1">
                  <span className="truncate">PRODUCT NAME</span>
                  <div 
                    onClick={handleToggleSearchMode}
                    className="bg-[#007bff] hover:bg-[#0069d9] text-white px-1.5 py-0.5 rounded-[3px] flex items-center gap-1 text-[10px] font-bold transition-colors cursor-pointer shadow-sm flex-shrink-0 select-none"
                    title="Click to change search mode"
                  >
                     <Filter className="w-3 h-3" /> {productSearchMode}
                  </div>
                </div>
              </div>
              {settings.showBatchNo && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">BATCH NO</div>}
              {settings.primaryOpeningQty && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col items-center justify-center hover:bg-gray-700 transition-colors leading-tight">P.QTY</div>}
              {settings.pUnit && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col items-center justify-center hover:bg-gray-700 transition-colors leading-tight">P.Unit</div>}
              {settings.secOpeningQty && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col items-center justify-center hover:bg-gray-700 transition-colors leading-tight">S.QTY</div>}
              {settings.sUnit && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col items-center justify-center hover:bg-gray-700 transition-colors leading-tight">S.Unit</div>}
              {settings.showHSN && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col justify-center text-teal-300 hover:bg-gray-700 transition-colors">HSN</div>}
              {settings.showGST && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col justify-center text-teal-300 hover:bg-gray-700 transition-colors">GST %</div>}
              {settings.showFreeQty && <div className="border-r border-gray-600 py-2 text-[12px] font-bold text-[#ffc107] flex items-center justify-center hover:bg-gray-700 transition-colors">FREE</div>}
              {settings.showMRP && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">MRP</div>}
              {settings.showPurchasePrice && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">PUR. P.</div>}
              <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col justify-center leading-tight hover:bg-gray-700 transition-colors">
                <span className="font-normal text-[10px]">(TAX EXCLUDED)</span>
                <div className="flex items-center justify-center gap-1 mt-0.5">
                  <div className="w-[20px] h-[10px] bg-[#117a8b] rounded-full relative">
                    <div className="w-[8px] h-[8px] bg-white rounded-full absolute top-[1px] left-[1px]"></div>
                  </div>
                  PRICE
                </div>
              </div>
              {settings.showDiscount && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center text-blue-300 hover:bg-gray-700 transition-colors">DISC 1</div>}
              {settings.showDiscount2 && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center text-blue-300 hover:bg-gray-700 transition-colors">DISC 2</div>}
              {settings.showIMEI && <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex flex-col items-center justify-center text-purple-300 hover:bg-gray-700 transition-colors leading-tight"><span>IMEI /</span><span>SPECS</span></div>}
              <div className="border-r border-gray-600 py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">AMOUNT</div>
              <div className="py-2 text-[12px] font-bold flex items-center justify-center hover:bg-gray-700 transition-colors">ACTION</div>
            </div>

            {/* Input Row */}
            <div style={{ gridTemplateColumns }} className="grid bg-white border-b border-gray-200">
              <div className="border-r border-gray-200 flex items-center justify-center p-1 bg-gray-600 text-white font-bold text-[12px]">
                1
              </div>
              
              {settings.showProductCode && (
                <div className="border-r border-gray-200 p-1 flex">
                  <input type="text" value={productCode} onChange={(e) => setProductCode(e.target.value)} placeholder="Code" className="w-full h-full border border-gray-200 rounded-[3px] px-1 text-[12px] outline-none" />
                </div>
              )}
              
              {settings.showCompany && (
                <div className="border-r border-gray-200 p-1 flex relative items-center">
                  <input 
                    type="text" 
                    list="brand-options-po"
                    value={brandName} 
                    onChange={(e) => setBrandName(e.target.value)} 
                    placeholder="Enter Brand Name" 
                    className="w-full h-full border border-gray-200 rounded-[3px] pl-1 pr-6 text-[12px] outline-none" 
                  />
                  <datalist id="brand-options-po">
                    {Array.from(new Set(products.map(p => p.brand).filter(Boolean))).map((brand, idx) => (
                      <option key={idx} value={brand} />
                    ))}
                  </datalist>
                  {brandName && (
                    <button type="button" onClick={() => setBrandName('')} className="absolute right-2 text-gray-400 hover:text-gray-600 transition-colors cursor-pointer" title="Clear Brand">
                      <X className="w-3.5 h-3.5" />
                    </button>
                  )}
                </div>
              )}

              <div className="border-r border-gray-200 p-1 flex relative min-w-0">
                <div className="flex-1 min-w-0">
                  <ProductSelectDropdown 
                    products={brandName ? products.filter(p => p.brand === brandName) : products}
                    value={selectedProductId}
                    onChange={handleProductSelect}
                    onEdit={(product) => {
                      setEditingProduct(product);
                      setIsProductModalOpen(true);
                    }}
                    onDelete={handleDeleteProduct}
                    showPurchasePrice={false}
                    searchMode={productSearchMode}
                  />
                </div>
              </div>

              {settings.showBatchNo && (
                <div className="border-r border-gray-200 p-1 flex items-center justify-center relative">
                  <div className={`flex items-center justify-between w-full h-full border rounded-[3px] px-1 bg-[#b8e2f2] ${activeBatchDropdownOpen ? 'border-[#90c5da]' : 'border-transparent'}`}>
                    <input 
                      type="text" 
                      value={batchNo} 
                      onChange={(e) => setBatchNo(e.target.value)}
                      onClick={() => setActiveBatchDropdownOpen(true)}
                      onBlur={() => setTimeout(() => setActiveBatchDropdownOpen(false), 200)}
                      onKeyDown={(e) => {
                        if (e.key === 'Enter' && activeBatchDropdownOpen && batchNo) {
                          e.preventDefault();
                          setActiveBatchDropdownOpen(false);
                          setTempBatchData({ batchNo: batchNo || '', expDate: expDate || '' });
                          setIsBatchModalOpen(true);
                        }
                      }}
                      placeholder="Batch No" 
                      className="w-full h-full bg-transparent text-[12px] outline-none text-gray-800 font-bold" 
                    />
                    <ChevronDown size={14} className="text-gray-400 cursor-pointer" onClick={() => setActiveBatchDropdownOpen(!activeBatchDropdownOpen)} />
                  </div>
                  
                  {activeBatchDropdownOpen && batchNo && (
                    <div className="absolute top-[calc(100%-4px)] left-1 min-w-[180px] bg-[#b8e2f2] shadow-md z-[60] border-t border-white rounded-b-[3px]">
                      <div 
                        className="p-1.5 flex justify-center items-center hover:bg-[#a5d7ea] transition-colors cursor-pointer"
                        onMouseDown={(e) => {
                          e.preventDefault();
                          e.stopPropagation();
                          setActiveBatchDropdownOpen(false);
                          setTempBatchData({ batchNo: batchNo || '', expDate: expDate || '' });
                          setIsBatchModalOpen(true);
                        }}
                      >
                        <span className="font-bold text-[#007bff] text-[14px]">Add item "{batchNo}"</span>
                      </div>
                    </div>
                  )}
                </div>
              )}

              {settings.primaryOpeningQty && (
                <div className="border-r border-gray-200 p-1">
                   <input type="number" placeholder="0" value={primaryOpeningQty} onChange={(e) => setPrimaryOpeningQty(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-2 text-[13px] outline-none text-center font-bold" />
                </div>
              )}
              {settings.pUnit && (
                <div className="border-r border-gray-200 p-1 flex items-center justify-center">
                  <input type="text" value={pUnit} onChange={(e) => setPUnit(e.target.value)} placeholder="Unit" className="w-full h-full border border-gray-200 rounded-[3px] px-1 text-[12px] outline-none text-center bg-white" />
                </div>
              )}
              {settings.secOpeningQty && (
                <div className="border-r border-gray-200 p-1">
                   <input type="number" placeholder="0" value={secOpeningQty} onChange={(e) => setSecOpeningQty(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-2 text-[13px] outline-none text-center font-bold" />
                </div>
              )}
              {settings.sUnit && (
                <div className="border-r border-gray-200 p-1 flex items-center justify-center">
                  <input type="text" value={sUnit} onChange={(e) => setSUnit(e.target.value)} placeholder="Unit" className="w-full h-full border border-gray-200 rounded-[3px] px-1 text-[12px] outline-none text-center bg-white" />
                </div>
              )}
              {settings.showHSN && (
                <div className="border-r border-gray-200 p-1">
                   <input type="text" placeholder="HSN" value={hsn} onChange={(e) => setHsn(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-1 text-[12px] outline-none text-center text-teal-700 font-bold" />
                </div>
              )}
              {settings.showGST && (
                <div className="border-r border-gray-200 p-1">
                   <input type="number" placeholder="0" value={gstRate} onChange={(e) => setGstRate(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-1 text-[12px] outline-none text-center text-teal-700 font-bold" />
                </div>
              )}
              {settings.showFreeQty && (
                <div className="border-r border-gray-200 p-1">
                   <input type="number" placeholder="0" value={freeQty} onChange={(e) => setFreeQty(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-2 text-[13px] outline-none text-center text-[#d39e00] font-bold" />
                </div>
              )}

              {settings.showMRP && (
                <div className="border-r border-gray-200 p-1">
                   <input 
                     type="number" 
                     value={mrp}
                     onChange={(e) => setMrp(Number(e.target.value))}
                     className="w-full h-full border border-gray-200 rounded-[3px] px-2 text-[13px] outline-none text-center font-bold" 
                   />
                </div>
              )}

              {settings.showPurchasePrice && (
                <div className="border-r border-gray-200 p-1">
                   <input type="number" placeholder="0" value={purchasePrice} onChange={(e) => setPurchasePrice(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-2 text-[13px] outline-none text-center font-bold" />
                </div>
              )}

              <div className="border-r border-gray-200 p-1">
                <input 
                  type="number" 
                  value={price}
                  onChange={(e) => setPrice(Number(e.target.value))}
                  className="w-full h-full border border-gray-200 rounded-[3px] px-2 text-[13px] outline-none text-center font-bold" 
                />
              </div>

              {settings.showDiscount && (
                <div className="border-r border-gray-200 p-1 flex">
                   <input 
                     type="number" 
                     value={disc1}
                     onChange={(e) => setDisc1(Number(e.target.value))}
                     className="w-[60%] h-full border border-gray-200 rounded-l-[3px] px-1 text-[13px] outline-none text-center font-bold border-r-0" 
                   />
                   <div className="w-[40%] bg-gray-50 border border-gray-200 rounded-r-[3px] flex items-center justify-center text-[12px] text-gray-500 font-bold">%</div>
                </div>
              )}
              {settings.showDiscount2 && (
                <div className="border-r border-gray-200 p-1 flex">
                   <input type="number" value={disc2} onChange={(e) => setDisc2(Number(e.target.value))} className="w-[60%] h-full border border-gray-200 rounded-l-[3px] px-1 text-[13px] outline-none text-center font-bold border-r-0" />
                   <div className="w-[40%] bg-gray-50 border border-gray-200 rounded-r-[3px] flex items-center justify-center text-[12px] text-gray-500 font-bold">%</div>
                </div>
              )}
              {settings.showIMEI && (
                <div className="border-r border-gray-200 p-1">
                   <input type="text" placeholder="IMEI / Specs" value={imei} onChange={(e) => setImei(e.target.value)} className="w-full h-full border border-gray-200 rounded-[3px] px-1 text-[12px] outline-none text-center text-purple-700 font-bold" />
                </div>
              )}

              <div className="border-r border-gray-200 p-1 flex items-center justify-center text-[13px] font-bold text-gray-800 bg-gray-50">
                {finalAmount.toFixed(2)}
              </div>
              
              <div className="border-r border-gray-200 p-1 flex items-center justify-center gap-2">
                <button className="bg-[#28a745] hover:bg-[#218838] text-white p-1 rounded-[3px] transition-colors"><Plus className="w-3.5 h-3.5" strokeWidth={3} /></button>
                <button className="bg-transparent rounded-[3px] p-0.5 text-gray-500 hover:text-gray-700 transition-colors">
                  <Edit className="w-4 h-4" />
                </button>
              </div>
            </div>
            
          </div>
        </div>

        {/* Calculations and Footer Area */}
        <div className="bg-white border-t border-gray-200 p-4 grid grid-cols-1 lg:grid-cols-[1fr_350px] gap-6">
          {/* Left Side (Totals, Remark, Terms) */}
          <div className="flex flex-col gap-4">
            
            <div className="summary-stats grid grid-cols-4 gap-2">
              <div className="border border-gray-200 bg-[#f8f9fa] rounded-[3px] p-2 flex flex-col items-center justify-center text-center">
                <span className="text-[12px] font-bold text-gray-700">Total Qty (Inc. Free)</span>
                <span className="text-[14px] font-bold text-[#007bff]">{totalQty}</span>
              </div>
              <div className="border border-gray-200 bg-[#f8f9fa] rounded-[3px] p-2 flex flex-col items-center justify-center text-center">
                <span className="text-[12px] font-bold text-gray-700">Taxable</span>
                <span className="text-[14px] font-bold text-[#28a745]">{finalAmount.toFixed(2)}</span>
              </div>
              <div className="border border-gray-200 bg-[#f8f9fa] rounded-[3px] p-2 flex flex-col items-center justify-center text-center">
                <span className="text-[12px] font-bold text-gray-700">CGST</span>
                <span className="text-[14px] font-bold text-[#007bff]">0</span>
              </div>
              <div className="border border-gray-200 bg-[#f8f9fa] rounded-[3px] p-2 flex flex-col items-center justify-center text-center">
                <span className="text-[12px] font-bold text-gray-700">SGST</span>
                <span className="text-[14px] font-bold text-[#007bff]">0</span>
              </div>
            </div>

            <div>
              <label className="block text-[13px] font-bold text-gray-800 mb-1">Remark</label>
              <textarea 
                placeholder="Remark..." 
                className="w-full min-w-0 border border-gray-300 rounded-[3px] px-3 py-1.5 text-[13px] focus:outline-none focus:border-[#4F46E5] resize-none h-[40px] text-gray-400"
              />
            </div>

            <div className="flex flex-col text-[13px]">
               <div className="flex flex-wrap items-center gap-1 mb-1 text-gray-500 text-[15px]">
                 Terms <PlusCircle className="w-4 h-4 text-[#4F46E5] cursor-pointer" />
               </div>
               <span className="font-bold text-gray-600">1.Goods once sold will not be taken back or exchanged</span>
            </div>

          </div>

          {/* Right Side (Summary Calculations) */}
          <div className="flex flex-col gap-3">
             <div className="flex items-center justify-between">
               <span className="text-[13px] font-bold text-gray-800">Subtotal:</span>
               <div className="w-[200px] bg-[#e9ecef] min-w-0 border border-gray-300 rounded-[3px] px-3 py-1 text-[13px] text-gray-800 font-bold text-right">
                 {finalAmount.toFixed(2)}
               </div>
             </div>

             <div className="flex justify-between items-start">
               <span className="text-[13px] font-bold text-gray-800 mt-3">Discount:</span>
               <div className="w-[200px] flex gap-2">
                 <div className="flex-1 relative mt-[18px]">
                   <span className="absolute -top-[18px] left-0 text-[11px] font-bold text-gray-800">Dis.%</span>
                   <input type="text" value={effectiveDiscPercent} className="w-full min-w-0 border border-gray-300 rounded-[3px] px-2 py-1 text-[13px] outline-none bg-white text-right text-blue-700 font-bold" readOnly />
                 </div>
                 <div className="flex-1 relative mt-[18px]">
                   <span className="absolute -top-[18px] left-0 text-[11px] font-bold text-gray-800">Dis. Amount</span>
                   <input type="text" value={totalDiscAmount.toFixed(2)} className="w-full min-w-0 border border-gray-300 rounded-[3px] px-2 py-1 text-[13px] outline-none bg-white text-right text-blue-700 font-bold" readOnly />
                 </div>
               </div>
             </div>

             <div className="flex justify-between items-start">
               <span className="text-[13px] font-bold text-gray-800 mt-3">Fright Charges:</span>
               <div className="w-[200px] flex gap-2">
                 <div className="flex-1 relative mt-[18px]">
                   <span className="absolute -top-[18px] left-0 text-[11px] font-bold text-gray-800">Amount</span>
                   <input type="text" value="0" className="w-full min-w-0 border border-gray-300 rounded-[3px] px-2 py-1 text-[13px] outline-none bg-white text-right" readOnly />
                 </div>
                 <div className="flex-1 relative mt-[18px]">
                   <span className="absolute -top-[18px] left-0 text-[11px] font-bold text-gray-800">Gst %</span>
                   <input type="text" value="0" className="w-full min-w-0 border border-gray-300 rounded-[3px] px-2 py-1 text-[13px] outline-none bg-white text-right" readOnly />
                 </div>
               </div>
             </div>

             <div className="flex items-center justify-between mt-1">
               <span className="text-[13px] font-bold text-gray-800">Final Amount:</span>
               <div className="w-[200px] bg-[#e9ecef] min-w-0 border border-gray-300 rounded-[3px] px-3 py-1 text-[14px] text-[#28a745] font-bold text-right shadow-sm border-[#28a745]">
                 {finalAmount.toFixed(2)}
               </div>
             </div>
          </div>

        </div>
      </div>

      {/* Fixed Bottom Action Bar */}
      <div className="fixed bottom-0 left-0 md:left-[220px] right-0 bg-[#343a40] z-40 px-4 py-2 flex items-center justify-between shadow-[0_-4px_6px_-1px_rgba(0,0,0,0.1)]">
        <div className="flex flex-wrap items-center gap-1 text-[12px] font-bold">
          <span className="text-white">Last Invoice Total:</span>
          <span className="text-[#ffc107]">0</span>
        </div>
        
        <div className="flex items-center justify-center gap-1.5 flex-1 max-w-[400px] mx-auto">
          <button onClick={handleSave} className="flex items-center gap-1 bg-[#28a745] hover:bg-[#218838] text-white px-3 py-1.5 rounded-[3px] text-[13px] transition-colors">
            <Check className="w-4 h-4" strokeWidth={3} />
            Save
          </button>
          
          <div className="flex items-center relative">
            <button 
              className="flex items-center gap-1 bg-[#ffc107] text-gray-900 px-3 py-1.5 rounded-l-[3px] text-[13px] cursor-default"
            >
              <RefreshCw className="w-3.5 h-3.5" strokeWidth={3} />
              Convert Type
            </button>
            <button 
              className="bg-[#ffc107] text-gray-900 px-2 py-1.5 rounded-r-[3px] border-l border-[#d39e00] cursor-default"
            >
              <ChevronDown className="w-4 h-4" strokeWidth={3} />
            </button>
          </div>

          <button 
            onClick={() => window.print()}
            className="flex items-center gap-1 bg-[#4F46E5] hover:bg-[#4338ca] text-white px-3 py-1.5 rounded-[3px] text-[13px] transition-colors"
          >
            <Printer className="w-4 h-4" strokeWidth={3} />
            Print
          </button>

          <button 
            onClick={() => navigate('/dashboard')}
            className="flex items-center gap-1 bg-[#dc3545] hover:bg-[#c82333] text-white px-3 py-1.5 rounded-[3px] text-[13px] transition-colors"
          >
            <X className="w-4 h-4" strokeWidth={3} />
            Close
          </button>
        </div>

        <button className="flex items-center gap-2 bg-[#23272b] hover:bg-[#1d2124] text-white px-3 py-1.5 rounded-[3px] text-[12px] border border-gray-600 transition-colors invisible sm:visible">
          <Grip className="w-4 h-4" />
          Shortcut keys
          <ChevronDown className="w-3.5 h-3.5 ml-1" strokeWidth={3} />
        </button>
      </div>

      </div>

      {/* Batch Details Modal */}
      {isBatchModalOpen && (
        <div className="fixed inset-0 bg-black/30 z-[100] flex items-center justify-center">
          <div className="bg-white rounded-[4px] shadow-lg w-[450px] overflow-hidden flex flex-col">
            <div className="bg-[#007bff] px-3 py-2 flex items-center justify-between">
              <div className="flex items-center gap-2">
                <h3 className="text-white font-bold text-[15px]">Enter Batch Details</h3>
                <button onClick={() => setIsBatchSettingsOpen(true)} className="text-white/80 hover:text-white transition-colors" title="Settings">
                  <Settings className="w-4 h-4" />
                </button>
              </div>
              <button onClick={() => setIsBatchModalOpen(false)} className="text-[#dc3545] hover:text-red-600">
                <X className="w-6 h-6" strokeWidth={3} />
              </button>
            </div>
            
            {isBatchSettingsOpen ? (
              <div className="p-4 flex flex-col gap-4">
                <h4 className="font-bold text-[14px] text-gray-800 border-b pb-1">Batch Settings</h4>
                
                <div className="flex items-center justify-between">
                  <label className="text-[13px] font-medium text-gray-700">Date Format</label>
                  <select 
                    value={batchSettings.dateFormat}
                    onChange={(e) => setBatchSettings({...batchSettings, dateFormat: e.target.value})}
                    className="border border-gray-300 rounded-[3px] px-2 py-1 text-[13px] outline-none"
                  >
                    <option value="DD/MM/YYYY">Full Date (DD/MM/YYYY)</option>
                    <option value="MM/YYYY">Month & Year (MM/YYYY)</option>
                  </select>
                </div>
                
                <div className="flex items-center justify-between">
                  <label className="text-[13px] font-medium text-gray-700">Expiry Tracking</label>
                  <label className="relative inline-flex items-center cursor-pointer">
                    <input type="checkbox" className="sr-only peer" checked={batchSettings.showExpiry} onChange={(e) => setBatchSettings({...batchSettings, showExpiry: e.target.checked})} />
                    <div className="w-9 h-5 bg-gray-200 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-[#28a745]"></div>
                  </label>
                </div>
                
                <div className="flex items-center justify-between">
                  <label className="text-[13px] font-medium text-gray-700">Manufacturing Tracking</label>
                  <label className="relative inline-flex items-center cursor-pointer">
                    <input type="checkbox" className="sr-only peer" checked={batchSettings.showMfg} onChange={(e) => setBatchSettings({...batchSettings, showMfg: e.target.checked})} />
                    <div className="w-9 h-5 bg-gray-200 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-[#28a745]"></div>
                  </label>
                </div>

                <div className="flex justify-end mt-2">
                  <button 
                    onClick={() => setIsBatchSettingsOpen(false)}
                    className="bg-[#4F46E5] hover:bg-[#4338ca] text-white px-4 py-1.5 rounded-[3px] text-[13px] font-medium transition-colors"
                  >
                    Done
                  </button>
                </div>
              </div>
            ) : (
              <>
                <div className="p-4 grid grid-cols-2 gap-4">
                  <div className="flex flex-col gap-1 col-span-2 sm:col-span-1">
                    <label className="text-[13px] font-bold text-gray-800">Batch No :</label>
                    <input 
                      type="text" 
                      value={tempBatchData.batchNo} 
                      onChange={(e) => setTempBatchData({ ...tempBatchData, batchNo: e.target.value })}
                      className="w-full border border-[#90c5da] bg-[#b8e2f2] rounded-[3px] px-2 py-1.5 text-[13px] outline-none text-gray-800 font-bold"
                      autoFocus
                    />
                  </div>
                  
                  {batchSettings.showMfg && (
                    <div className="flex flex-col gap-1 col-span-2 sm:col-span-1">
                      <label className="text-[13px] font-bold text-gray-800">MFG Date:</label>
                      <input 
                        type={batchSettings.dateFormat === 'MM/YYYY' ? 'month' : 'date'} 
                        value={tempBatchData.mfgDate} 
                        onChange={(e) => setTempBatchData({ ...tempBatchData, mfgDate: e.target.value })}
                        className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[13px] outline-none text-gray-800"
                      />
                    </div>
                  )}

                  {batchSettings.showExpiry && (
                    <div className="flex flex-col gap-1 col-span-2 sm:col-span-1">
                      <label className="text-[13px] font-bold text-gray-800">Expiry Date:</label>
                      <input 
                        type={batchSettings.dateFormat === 'MM/YYYY' ? 'month' : 'date'} 
                        value={tempBatchData.expDate} 
                        onChange={(e) => setTempBatchData({ ...tempBatchData, expDate: e.target.value })}
                        className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[13px] outline-none text-gray-800"
                      />
                    </div>
                  )}
                </div>
                <div className="px-4 py-3 border-t border-gray-200 flex justify-end">
                  <button 
                    onClick={() => {
                      if (!tempBatchData.batchNo.trim()) {
                        alert("Batch Number is mandatory.");
                        return;
                      }
                      if (batchSettings.showMfg && !tempBatchData.mfgDate) {
                        alert("MFG Date is mandatory when tracking is enabled.");
                        return;
                      }
                      if (batchSettings.showExpiry && !tempBatchData.expDate) {
                        alert("Expiry Date is mandatory when tracking is enabled.");
                        return;
                      }
                      
                      setBatchNo(tempBatchData.batchNo);
                      setMfgDate(tempBatchData.mfgDate);
                      setExpDate(tempBatchData.expDate);
                      setIsBatchModalOpen(false);
                    }}
                    className="border border-gray-800 text-gray-800 hover:bg-gray-100 px-4 py-1.5 rounded-[3px] text-[13px] font-medium transition-colors"
                  >
                    Okay
                  </button>
                </div>
              </>
            )}
          </div>
        </div>
      )}

      {/* Import Invoice AI Modal */}
      <ImportInvoiceAIModal 
        isOpen={isImportModalOpen}
        onClose={() => setIsImportModalOpen(false)}
        onImport={(data) => {
          setIsImportModalOpen(false);
        }}
      />

      <PartyMasterModal 
        isOpen={isSupplierModalOpen}
        onClose={() => { setIsSupplierModalOpen(false); setEditingSupplier(null); }}
        editData={editingSupplier}
        onSave={handleSaveSupplier}
        defaultType="COMPANY"
      />

      <ItemMasterModal 
        isOpen={isProductModalOpen}
        onClose={() => { setIsProductModalOpen(false); setEditingProduct(null); }}
        editData={editingProduct}
        onSave={async (newProduct) => {
          try {
            const payload = {
              ...newProduct,
              sku: newProduct.sku || `SKU${Date.now()}-${Math.floor(1000 + Math.random() * 9000)}`,
              price: parseFloat(newProduct.price) || 0,
              mrp: parseFloat(newProduct.mrp) || 0,
              stock: parseInt(newProduct.qty) || 0,
            };
            if (editingProduct) {
              await apiClient.put(`/products/${editingProduct.id}`, payload);
            } else {
              const res = await apiClient.post('/products', payload);
              if (res.data && res.data.data && res.data.data.id) {
                setSelectedProductId(res.data.data.id);
              }
            }
            fetchProducts();
          } catch (error) {
            console.error('Failed to save product:', error);
            alert('Failed to save product');
          }
        }}
      />
    </>
  );
}

const FilterIcon = ({ className }) => (
  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" className={className}>
    <polygon points="22 3 2 3 10 12.46 10 19 14 21 14 12.46 22 3" />
  </svg>
);
