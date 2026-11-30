import ApplicationLogo from "@/Components/ApplicationLogo";
import { Head, Link } from "@inertiajs/react";

const SECTIONS = [
  {
    title: "1. Information We Collect",
    body: [
      "Account details you provide directly, including your name, email address, password hash, profile avatar, cover image, and workspace project or task data.",
      "Authentication and security metadata such as Two-Factor Authentication (TOTP) status, connected OAuth provider identifiers (GitHub, GitLab, X), and login history timestamps.",
      "Collaboration records created inside the workspace, including projects, tasks, comments, mentions, real-time chat messages, and uploaded file attachments.",
    ],
  },
  {
    title: "2. How We Use Your Information",
    body: [
      "Provide, maintain, and secure workspace project management, real-time chat, and notification features.",
      "Enforce role-based access control (RBAC), session idle timeouts, and multi-factor authentication protections.",
      "Deliver transactional emails, assignment alerts, and requested product updates.",
    ],
  },
  {
    title: "3. AI-Assisted Features",
    body: [
      "When you explicitly trigger AI Task Enhancement or AI Task Breakdown, only the relevant task title, description, and authorized project summary are sent to Amazon Bedrock to generate suggestions.",
      "AI requests are processed transiently and are not used to train public third-party foundation models.",
    ],
  },
  {
    title: "4. Data Storage & Security",
    body: [
      "Application data is stored on encrypted AWS infrastructure (RDS MySQL, Amazon S3 / Cloudflare R2 for media uploads, and Amazon DynamoDB for chat messages).",
      "Passwords are hashed using strong adaptive hashing, traffic is encrypted in transit via HTTPS (TLS), and access is governed by strict per-project membership policies.",
    ],
  },
  {
    title: "5. Cookies & Sessions",
    body: [
      "We use strictly necessary HTTP cookies to maintain authenticated sessions, CSRF protection tokens, and subdomain session switching.",
      "We do not use third-party advertising or cross-site tracking cookies.",
    ],
  },
  {
    title: "6. Third-Party OAuth Services",
    body: [
      "If you choose to sign in via GitHub, GitLab, or X, we receive only the basic profile identifiers authorized by your OAuth consent so we can link or create your workspace account.",
      "You can unlink external OAuth providers at any time from your Profile settings.",
    ],
  },
  {
    title: "7. Data Retention & Account Deletion",
    body: [
      "Your workspace content remains stored while your account is active so team collaboration stays intact.",
      "You may update your profile details or permanently delete your account from the Profile page, which removes your personal credentials and revokes active sessions.",
    ],
  },
  {
    title: "8. Your Rights",
    body: [
      "You have the right to access, correct, export, or request deletion of your personal account information stored in this workspace.",
    ],
  },
  {
    title: "9. Contact Us",
    body: [
      "If you have questions about this Privacy Policy or how your data is handled, please contact the workspace administrator via GitHub Issues or your organization support channel.",
    ],
  },
];

export default function PrivacyPolicy({ auth }) {
  return (
    <div className="min-h-screen bg-gray-100 dark:bg-gray-900 text-gray-800 dark:text-gray-200 py-10 px-4 sm:px-6 lg:px-8">
      <Head title="Privacy Policy" />

      <div className="max-w-3xl mx-auto">
        <div className="flex items-center justify-between mb-6">
          <Link href="/" className="flex items-center gap-2.5">
            <ApplicationLogo className="w-9 h-9 fill-current text-indigo-600 dark:text-indigo-400" />
            <span className="font-semibold text-base text-gray-900 dark:text-white">
              Project Management
            </span>
          </Link>

          <Link
            href={auth?.user ? route("dashboard") : route("login")}
            className="text-sm font-medium text-indigo-600 dark:text-indigo-400 hover:underline"
          >
            {auth?.user ? "Back to Dashboard" : "Log in"}
          </Link>
        </div>

        <div className="bg-white dark:bg-gray-800 shadow-sm sm:rounded-xl border border-gray-200 dark:border-gray-700 p-6 sm:p-10 space-y-6">
          <header className="border-b border-gray-200 dark:border-gray-700 pb-5">
            <h1 className="text-2xl sm:text-3xl font-bold text-gray-900 dark:text-white">
              Privacy Policy
            </h1>
            <p className="mt-2 text-sm text-gray-500 dark:text-gray-400">
              Last updated: November 30, 2026
            </p>
            <p className="mt-3 text-sm leading-relaxed text-gray-600 dark:text-gray-300">
              This Privacy Policy explains how Project Management collects,
              uses, stores, and safeguards information when you use our web
              application and related services.
            </p>
          </header>

          <div className="space-y-6">
            {SECTIONS.map((section) => (
              <section key={section.title}>
                <h2 className="text-lg font-semibold text-gray-900 dark:text-white">
                  {section.title}
                </h2>
                <ul className="mt-2 list-disc pl-5 space-y-1.5 text-sm leading-relaxed text-gray-600 dark:text-gray-300">
                  {section.body.map((item, idx) => (
                    <li key={idx}>{item}</li>
                  ))}
                </ul>
              </section>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
