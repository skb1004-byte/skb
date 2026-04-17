// Smooth scrolling for navigation links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Handle form submission
function handleSubmit(event) {
    event.preventDefault();
    
    const form = event.target;
    const formData = new FormData(form);
    
    // Get form values
    const name = form.querySelector('input[placeholder="Your Name"]').value;
    const email = form.querySelector('input[placeholder="Your Email"]').value;
    const message = form.querySelector('textarea').value;
    
    // Simple client-side validation
    if (!name || !email || !message) {
        alert('Please fill in all fields');
        return;
    }
    
    // Log the form data (in a real application, you'd send this to a server)
    console.log('Form submitted:', {
        name,
        email,
        message,
        timestamp: new Date().toISOString()
    });
    
    // Show success message
    alert('Thank you for your message! We will get back to you soon.');
    
    // Reset form
    form.reset();
}

// Add scroll animation to elements
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver(function(entries) {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.animation = 'fadeInUp 0.6s ease forwards';
            observer.unobserve(entry.target);
        }
    });
}, observerOptions);

// Observe feature cards and service items
document.querySelectorAll('.feature-card, .service-item').forEach(el => {
    el.style.opacity = '0';
    observer.observe(el);
});

// Add click animation to CTA button
document.querySelector('.cta-button').addEventListener('click', function() {
    this.style.transform = 'scale(0.95)';
    setTimeout(() => {
        this.style.transform = '';
    }, 100);
    
    // Scroll to services section
    document.getElementById('services').scrollIntoView({ behavior: 'smooth' });
});

// Mobile menu toggle (if needed for smaller screens)
const createMobileMenu = () => {
    const navMenu = document.querySelector('.nav-menu');
    if (window.innerWidth <= 768) {
        navMenu.style.display = navMenu.style.display === 'flex' ? 'none' : 'flex';
    }
};

// Detect page visibility for analytics (optional)
document.addEventListener('visibilitychange', function() {
    if (document.visibilityState === 'visible') {
        console.log('User returned to page');
    } else {
        console.log('User left page');
    }
});
