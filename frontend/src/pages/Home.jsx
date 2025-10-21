import { motion } from 'framer-motion'
import { Link } from 'react-router-dom'
import { 
  CheckCircle, 
  Shield, 
  Zap, 
  Globe, 
  BarChart3, 
  Users,
  ArrowRight,
  Star,
  Play
} from 'lucide-react'

const Home = () => {
  const features = [
    {
      icon: <Shield className="w-6 h-6" />,
      title: "Secure Licensing",
      description: "Advanced encryption and device binding to protect your software from piracy."
    },
    {
      icon: <Zap className="w-6 h-6" />,
      title: "Instant Activation",
      description: "Automated license generation and activation within seconds of payment."
    },
    {
      icon: <Globe className="w-6 h-6" />,
      title: "Global Payments",
      description: "Accept payments worldwide with Stripe integration and multiple currencies."
    },
    {
      icon: <BarChart3 className="w-6 h-6" />,
      title: "Analytics Dashboard",
      description: "Track sales, activations, and user behavior with comprehensive analytics."
    },
    {
      icon: <Users className="w-6 h-6" />,
      title: "User Management",
      description: "Manage customers, licenses, and support requests from one central dashboard."
    },
    {
      icon: <CheckCircle className="w-6 h-6" />,
      title: "Easy Integration",
      description: "Simple API integration with comprehensive documentation and SDKs."
    }
  ]

  const testimonials = [
    {
      name: "Sarah Chen",
      role: "Software Developer",
      company: "TechCorp",
      content: "WebSellTool has revolutionized how we handle software licensing. The automated activation system saves us hours every week.",
      rating: 5
    },
    {
      name: "Michael Rodriguez",
      role: "Product Manager",
      company: "InnovateSoft",
      content: "The analytics dashboard gives us incredible insights into our customer behavior and sales patterns.",
      rating: 5
    },
    {
      name: "Emily Johnson",
      role: "CEO",
      company: "StartupXYZ",
      content: "Setting up our licensing system was incredibly easy. We went from idea to live sales in just one day.",
      rating: 5
    }
  ]

  return (
    <div className="min-h-screen">
      {/* Hero Section */}
      <section className="relative bg-gradient-to-br from-primary-50 via-white to-secondary-50 py-20 lg:py-32">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="text-center">
            <motion.div
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6 }}
            >
              <h1 className="text-4xl md:text-6xl font-bold text-gray-900 mb-6">
                Professional Software
                <span className="gradient-text block">Licensing Platform</span>
              </h1>
              <p className="text-xl text-gray-600 mb-8 max-w-3xl mx-auto">
                Automate your software sales with secure licensing, instant activation, 
                and comprehensive analytics. From startup to enterprise.
              </p>
            </motion.div>
            
            <motion.div
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.2 }}
              className="flex flex-col sm:flex-row gap-4 justify-center items-center"
            >
              <Link to="/register" className="btn-primary text-lg px-8 py-4">
                Start Free Trial
                <ArrowRight className="w-5 h-5 ml-2 inline" />
              </Link>
              <button className="flex items-center text-gray-700 hover:text-primary-600 font-medium">
                <Play className="w-5 h-5 mr-2" />
                Watch Demo
              </button>
            </motion.div>
          </div>
        </div>
      </section>

      {/* Features Section */}
      <section className="py-20 bg-white">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="text-center mb-16">
            <h2 className="text-3xl md:text-4xl font-bold text-gray-900 mb-4">
              Everything you need to sell software
            </h2>
            <p className="text-xl text-gray-600 max-w-2xl mx-auto">
              From secure licensing to payment processing, we've got you covered with enterprise-grade features.
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            {features.map((feature, index) => (
              <motion.div
                key={index}
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.6, delay: index * 0.1 }}
                className="card group hover:border-primary-200"
              >
                <div className="text-primary-600 mb-4 group-hover:scale-110 transition-transform duration-200">
                  {feature.icon}
                </div>
                <h3 className="text-xl font-semibold text-gray-900 mb-2">
                  {feature.title}
                </h3>
                <p className="text-gray-600">
                  {feature.description}
                </p>
              </motion.div>
            ))}
          </div>
        </div>
      </section>

      {/* Testimonials Section */}
      <section className="py-20 bg-gray-50">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="text-center mb-16">
            <h2 className="text-3xl md:text-4xl font-bold text-gray-900 mb-4">
              Trusted by developers worldwide
            </h2>
            <p className="text-xl text-gray-600">
              Join thousands of software companies using WebSellTool
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            {testimonials.map((testimonial, index) => (
              <motion.div
                key={index}
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.6, delay: index * 0.1 }}
                className="card"
              >
                <div className="flex items-center mb-4">
                  {[...Array(testimonial.rating)].map((_, i) => (
                    <Star key={i} className="w-5 h-5 text-yellow-400 fill-current" />
                  ))}
                </div>
                <p className="text-gray-600 mb-6 italic">
                  "{testimonial.content}"
                </p>
                <div>
                  <p className="font-semibold text-gray-900">{testimonial.name}</p>
                  <p className="text-sm text-gray-500">{testimonial.role} at {testimonial.company}</p>
                </div>
              </motion.div>
            ))}
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="py-20 bg-gradient-to-r from-primary-600 to-primary-700">
        <div className="max-w-4xl mx-auto text-center px-4 sm:px-6 lg:px-8">
          <motion.div
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.6 }}
          >
            <h2 className="text-3xl md:text-4xl font-bold text-white mb-4">
              Ready to start selling your software?
            </h2>
            <p className="text-xl text-primary-100 mb-8">
              Join thousands of developers who trust WebSellTool for their licensing needs.
            </p>
            <div className="flex flex-col sm:flex-row gap-4 justify-center">
              <Link to="/register" className="bg-white text-primary-600 px-8 py-4 rounded-xl font-semibold hover:bg-gray-50 transition-colors">
                Start Free Trial
              </Link>
              <Link to="/pricing" className="border-2 border-white text-white px-8 py-4 rounded-xl font-semibold hover:bg-white hover:text-primary-600 transition-colors">
                View Pricing
              </Link>
            </div>
          </motion.div>
        </div>
      </section>
    </div>
  )
}

export default Home
