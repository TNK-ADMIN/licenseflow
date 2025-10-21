import { useEffect, useState } from 'react'
import { Link, useSearchParams } from 'react-router-dom'
import { motion } from 'framer-motion'
import { CheckCircle, Download, Key, Mail } from 'lucide-react'

const PaymentSuccess = () => {
  const [searchParams] = useSearchParams()
  const [orderData, setOrderData] = useState(null)
  const [isLoading, setIsLoading] = useState(true)
  const sessionId = searchParams.get('session_id')

  useEffect(() => {
    if (sessionId) {
      // TODO: Fetch order data from API using session_id
      // Simulate API call
      setTimeout(() => {
        setOrderData({
          orderId: 'ORD-123456',
          product: 'WebSellTool Pro',
          amount: 99,
          licenseKey: 'PRO-ABC123-XYZ9',
          downloadUrl: '/download/webselltool-pro',
          email: 'user@example.com'
        })
        setIsLoading(false)
      }, 1000)
    } else {
      setIsLoading(false)
    }
  }, [sessionId])

  const copyToClipboard = (text) => {
    navigator.clipboard.writeText(text)
    // TODO: Show toast notification
  }

  if (isLoading) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600 mx-auto mb-4"></div>
          <p className="text-gray-600">Processing your payment...</p>
        </div>
      </div>
    )
  }

  if (!orderData) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="text-center">
          <div className="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
            <span className="text-red-600 text-2xl">!</span>
          </div>
          <h1 className="text-2xl font-bold text-gray-900 mb-2">Payment Error</h1>
          <p className="text-gray-600 mb-6">We couldn't process your payment. Please try again.</p>
          <Link to="/pricing" className="btn-primary">
            Try Again
          </Link>
        </div>
      </div>
    )
  }

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-2xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6 }}
          className="text-center mb-8"
        >
          <div className="w-20 h-20 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-6">
            <CheckCircle className="w-10 h-10 text-green-600" />
          </div>
          <h1 className="text-3xl font-bold text-gray-900 mb-2">
            Payment Successful!
          </h1>
          <p className="text-xl text-gray-600">
            Thank you for your purchase. Your license has been generated.
          </p>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6, delay: 0.2 }}
          className="bg-white rounded-2xl shadow-sm border border-gray-200 p-8 mb-8"
        >
          <h2 className="text-xl font-semibold text-gray-900 mb-6">Order Details</h2>
          
          <div className="space-y-4">
            <div className="flex justify-between items-center py-3 border-b border-gray-100">
              <span className="text-gray-600">Order ID</span>
              <span className="font-medium text-gray-900">{orderData.orderId}</span>
            </div>
            
            <div className="flex justify-between items-center py-3 border-b border-gray-100">
              <span className="text-gray-600">Product</span>
              <span className="font-medium text-gray-900">{orderData.product}</span>
            </div>
            
            <div className="flex justify-between items-center py-3 border-b border-gray-100">
              <span className="text-gray-600">Amount</span>
              <span className="font-medium text-gray-900">${orderData.amount}</span>
            </div>
            
            <div className="flex justify-between items-center py-3">
              <span className="text-gray-600">Status</span>
              <span className="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium text-green-600 bg-green-100">
                <CheckCircle className="w-3 h-3 mr-1" />
                Paid
              </span>
            </div>
          </div>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6, delay: 0.4 }}
          className="bg-white rounded-2xl shadow-sm border border-gray-200 p-8 mb-8"
        >
          <h2 className="text-xl font-semibold text-gray-900 mb-6">Your License Key</h2>
          
          <div className="bg-gray-50 rounded-xl p-4 mb-4">
            <div className="flex items-center justify-between">
              <code className="text-lg font-mono text-gray-900">{orderData.licenseKey}</code>
              <button
                onClick={() => copyToClipboard(orderData.licenseKey)}
                className="text-primary-600 hover:text-primary-700 font-medium"
              >
                Copy
              </button>
            </div>
          </div>
          
          <p className="text-sm text-gray-600 mb-6">
            Save this license key securely. You'll need it to activate your software.
          </p>
          
          <div className="bg-blue-50 border border-blue-200 rounded-xl p-4">
            <div className="flex items-start">
              <Key className="w-5 h-5 text-blue-600 mr-3 mt-0.5" />
              <div>
                <h3 className="font-medium text-blue-900 mb-1">How to activate your license</h3>
                <ol className="text-sm text-blue-800 space-y-1">
                  <li>1. Download and install the software</li>
                  <li>2. Open the application</li>
                  <li>3. Enter your license key when prompted</li>
                  <li>4. Enjoy your new software!</li>
                </ol>
              </div>
            </div>
          </div>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6, delay: 0.6 }}
          className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-8"
        >
          <Link
            to={orderData.downloadUrl}
            className="flex items-center justify-center p-4 bg-primary-600 text-white rounded-xl hover:bg-primary-700 transition-colors"
          >
            <Download className="w-5 h-5 mr-2" />
            Download Software
          </Link>
          
          <Link
            to="/dashboard"
            className="flex items-center justify-center p-4 border-2 border-primary-600 text-primary-600 rounded-xl hover:bg-primary-50 transition-colors"
          >
            <Key className="w-5 h-5 mr-2" />
            View Dashboard
          </Link>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6, delay: 0.8 }}
          className="bg-white rounded-2xl shadow-sm border border-gray-200 p-6"
        >
          <div className="flex items-start">
            <Mail className="w-5 h-5 text-gray-400 mr-3 mt-0.5" />
            <div>
              <h3 className="font-medium text-gray-900 mb-1">Confirmation Email Sent</h3>
              <p className="text-sm text-gray-600">
                We've sent a confirmation email with your license key and download links to{' '}
                <span className="font-medium">{orderData.email}</span>
              </p>
            </div>
          </div>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6, delay: 1.0 }}
          className="text-center mt-8"
        >
          <p className="text-gray-600 mb-4">
            Need help? Check out our{' '}
            <Link to="/docs" className="text-primary-600 hover:text-primary-700 font-medium">
              documentation
            </Link>{' '}
            or{' '}
            <Link to="/support" className="text-primary-600 hover:text-primary-700 font-medium">
              contact support
            </Link>
          </p>
        </motion.div>
      </div>
    </div>
  )
}

export default PaymentSuccess
