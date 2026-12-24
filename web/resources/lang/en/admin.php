<?php

return [
    'awaiting_access' => [
        'title'   => 'Waiting for access',
        'message' => 'Your account has been created, but no access has been granted yet. Please wait for an administrator to release your access.',
    ],
    'online'                => 'Online',
    'login'                 => 'Login',
    'register'              => 'Register',
    'already_have_account'  => 'Already have an account?',
    'dont_have_account'     => 'Don\'t have an account yet?',
    'logout'                => 'Logout',
    'setting'               => 'Settings',
    'name'                  => 'Name',
    'username'              => 'Username',
    'email'                 => 'E-mail',
    'password'              => 'Password',
    'password_confirmation' => 'Password confirmation',
    'forgot_password'       => 'Forgot password?',
    'reset_password'        => 'Reset Password',
    'send_reset_link'       => 'Send Password Reset Link',
    'back_to_login'         => 'Back to Login',
    'remember_me'           => 'Remember me',
    'user_setting'          => 'User setting',
    'avatar'                => 'Avatar',
    'list'                  => 'List',
    'new'                   => 'New',
    'create'                => 'Create',
    'delete'                => 'Delete',
    'remove'                => 'Remove',
    'edit'                  => 'Edit',
    'view'                  => 'View',
    'continue_editing'      => 'Continue editing',
    'continue_creating'     => 'Continue creating',
    'detail'                => 'Detail',
    'browse'                => 'Browse',
    'reset'                 => 'Reset',
    'export'                => 'Export',
    'batch_delete'          => 'Batch delete',
    'save'                  => 'Save',
    'refresh'               => 'Refresh',
    'syncing'               => 'Syncing',
    'order'                 => 'Order',
    'expand'                => 'Expand',
    'collapse'              => 'Collapse',
    'filter'                => 'Filter',
    'recycle_bin'           => 'Recycle',
    'search'                => 'Search',
    'close'                 => 'Close',
    'show'                  => 'Show',
    'entries'               => 'entries',
    'captcha'               => 'Captcha',
    'action'                => 'Action',
    'title'                 => 'Title',
    'description'           => 'Description',
    'back'                  => 'Back',
    'back_to_list'          => 'Back to List',
    'submit'                => 'Submit',
    'simulate'              => 'Simulate',
    'menu'                  => 'Menu',
    'input'                 => 'Input',
    'succeeded'             => 'Succeeded',
    'failed'                => 'Failed',
    'delete_confirm'        => 'Are you sure to delete this item ?',
    'delete_succeeded'      => 'Delete succeeded !',
    'delete_failed'         => 'Delete failed !',
    'update_succeeded'      => 'Update succeeded !',
    'save_succeeded'        => 'Save succeeded !',
    'refresh_succeeded'     => 'Refresh succeeded !',
    'login_successful'      => 'Login successful',
    'choose'                => 'Choose',
    'choose_file'           => 'Select file',
    'choose_image'          => 'Select image',
    'more'                  => 'More',
    'deny'                  => 'Permission denied',
    'administrator'         => 'Administrator',
    'roles'                 => 'Roles',
    'permissions'           => 'Permissions',
    'slug'                  => 'Slug',
    'created_at'            => 'Created At',
    'updated_at'            => 'Updated At',
    'deleted_at'            => 'Deleted At',
    'alert'                 => 'Alert',
    'parent_id'             => 'Parent',
    'icon'                  => 'Icon',
    'uri'                   => 'URI',
    'operation_log'         => 'Operation log',
    'parent_select_error'   => 'Parent select error',
    'pagination'            => [
        'range' => 'Showing :first to :last of :total entries',
    ],
    'page' => 'Page',
    'of' => 'of',
    'role'                  => 'Role',
    'permission'            => 'Permission',
    'route'                 => 'Route',
    'confirm'               => 'Confirm',
    'cancel'                => 'Cancel',
    'http'                  => [
        'method' => 'HTTP method',
        'path'   => 'HTTP path',
    ],
    'all_methods_if_empty'  => 'All methods if empty',
    'all'                   => 'All',
    'current_page'          => 'Current page',
    'selected_rows'         => 'Selected rows',
    'upload'                => 'Upload',
    'new_folder'            => 'New folder',
    'time'                  => 'Time',
    'size'                  => 'Size',
    'listbox'               => [
        'text_total'         => 'Showing all {0}',
        'text_empty'         => 'Empty list',
        'filtered'           => '{0} / {1}',
        'filter_clear'       => 'Show all',
        'filter_placeholder' => 'Filter',
    ],
    'grid_items_selected'    => '{n} items selected',

    'menu_titles'            => [

        // Coupons (MPNF) Menu
        'coupons_(mpnf)' => 'Coupons (MPNF)',
        'query_by_ean' => 'Query by EAN',
        'coupon_list' => 'Coupon List',
        'coupon_types' => 'Coupon Types',
        'types_by_store' => 'Types by Store',
        // Dashboard Menu
        'dashboard' => 'Dashboard',
        'sales' => 'Sales',
        'infra' => 'POS',

        // Admin Menu
        'admin' => 'Admin',
        'users' => 'Users',
        'roles' => 'Roles',
        'permission' => 'Permission',
        'Menu' => 'Menu',
        'operation_log' => 'Operation Log',

        // Entities Menu
        'entities' => 'Entities',
        'countries' => 'Countries',
        'brands' => 'Brands',
        'regions' => 'Regions',
        'servers' => 'Servers',
        'stores' => 'Stores',
        'workstations' => 'Workstations',
        'versions' => 'Versions',
        'real_time_type' => 'Real Time Type',
        'report_type' => 'Report Type',
        'certificates' => 'Certificates',

        // Financial PT
        'financial_pt' => 'Financial PT',
        'saft_pt' => 'SAFT PT',
        'atcud' => 'ATCUD',
        'export_saft' => 'Export SAFT',

        // Financial ES
        'financial_es' => 'Financial ES',
        'at_es_parameters' => 'AT ES Parameters',
        'at_es_control' => 'AT ES Control',
        'at_es_transactions' => 'AT ES Transactions',
        'at_es_transactions' => 'AT ES Transactions',

        // Process Menu
        'process' => 'Process',
        'sell_by_image' => 'Sell by Image',
        'structure' => 'Structure',
        'deploy' => 'Deploy',
        'broadcast_items' => 'Broadcast Items',
        'broadcast_images' => 'Broadcast Images',
        'export_sales' => 'Export Sales', //@todo tradução não funciona
        'payment_method_exchange' => 'Payment Method Exchange',
        'payment_methods' => 'Payment Methods',
        'safebags' => 'Safebags',
        'balance_sheet_-_close_auto' => "Balance Sheet - Close Auto",

        // Customer Skins Menu
        'customer_skins' => 'POS Images',
        'skins' => 'Images',
        'skin_campaigns' => 'Promotional Campaigns',
        'logs' => 'Logs',

        // Customer Printer Menu
        'customer_printer' => 'Receipt Images',
        'profiles' => 'Profiles',
        'images' => 'Images',
        'slots' => 'Slots',

        // Monitoring Menu
        'monitoring' => 'Monitoring',
        'interfaces_inbound' => 'Interfaces Inbound',
        'interfaces_outbound' => 'Interfaces Outbound',
        'articles' => 'Interfaces Inbound',
        'fire_events' => 'Blocked Outbound Events',
        'realtime' => 'Real Time',
        'real_time_-_today' => 'Real Time - Today',
        'server_transactions' => 'Server Transactions',
        'disk_spaces' => 'Server Disk Space',
        'workstations_reference_data' => 'POS Reference Data',
        'workstations_on' => 'POS On-line',
        'workstations_off' => 'POS Off-line',
        'workstations_open' => 'POS Open',
        'workstations_close' => 'POS Close',
        'workstations_queue' => 'POS Transactions',

        // Campaigns Menu
        'campaigns' => 'Campaigns',
        'items' => 'Items',
        'structures' => 'Structures',
        'stores_list' => 'Stores List',
        'items_list' => 'Items List',
        'structures_list' => 'Structures List',
        'vouchers' => 'Vouchers',
        'templates' => 'Templates',

        // Messages Menu
        'message_type' => 'Message Type',
        'messages' => 'Messages',

        // Reports Menu
        'reports' => 'Reports',
        'balance_sheets' => 'Server Balance Sheets',
        'promotions' => 'Promotions',
        'dynamic_reports' => 'Dynamic Reports',
        'dynamic_reports_files' => 'Dynamic Reports Files',
        'sales_items_detail' => 'Sales Items Detail',
        'remote_returns' => 'Remote Returns',
        'remote_returns_detail' => 'Remote Returns Detail',

        // Gift Cards Menu
        'gift_card'         => 'Gift Card',
        'individual_client' => 'Individual Client',
        'corporate_client'  => 'Corporate Client',
        'financial'         => 'Financial',
        'transactions'      => 'Transactions',
        'activation'        => 'Activation',
        'deactivation'      => 'Deactivation',
        'replacement'       => 'Replacement',
        'balance'           => 'Balance',
        'deposit'           => 'Deposit',
        'withdraw'          => 'Withdraw',
        'partnership_management' => 'Partnership Management',
        'partnership_balance'    => 'Partnership Balance',
        'corporate_deposit'      => 'Corporate Deposit',
        'corporate_withdraw'     => 'Corporate Withdraw',
        'import_movements'       => 'Import Movements',
        'corporate_management'   => 'Corporate Management',
        'full_statement'    => 'Full Statement',
        'statement_by_date' => 'Statement by Date',
        'totals'            => 'Totals',

        // Fiscal Documents Menu
        'fiscal_documents' => 'Fiscal Documents',

        // Store Access Menu
        'store_access' => 'Store Access',
        
        // Functional areas menu
        'fiscal_management' => 'Fiscal Management',
        'financial_management' => 'Financial Management',
        'commercial_management' => 'Commercial Management',
        'store_operations' => 'Store Operations',
        'employee_management' => 'Employee Management',
        'support_infrastructure' => 'Support & Monitoring',
        'marketing_management' => 'Marketing Management',
        'gift_card_financial' => 'Gift Card - Financial',
        'other_areas' => 'Other Areas',

        // Management
        'management' => 'Management',
        'postal_codes' => 'Postal Codes',

        // Configurations
        'config' => 'Configurations',

        // Scheduling
        'scheduling' => 'Scheduling',

        // Helpers Menu
        'helpers' => 'Helpers',
        'routes' => 'Routes',
        'scaffold' => 'Scaffold',
        'databaseterminal' => 'Database Terminal',
        'laravelartisan' => 'Laravel Artisan',

        // Log Viewer
        'log_viewer' => 'Log Viewer',

        // Env Manager
        'env_manager' => 'Env Manager',

        // Environment
        'environment' => 'Environment',

        'payments' => 'Payments',
        'broadcast' => 'Broadcast',
        'entity' => 'Entity',

        // Eletronic Documents
        'electronic_documents' => 'Electronic Documents',
        'signing_accounts' => 'Signing Accounts',

        // Consumer Services Externals Menu
        'adm_external_services' => 'ADM External Services',
        'user_management' => 'User Management',
        'employees' => 'Employees',
        'group' => 'Group',

        // Self Checkout Menu
        'self_checkout' => 'Self Checkout',
        'audits' => 'Audits',

        // Tools Menu
        'tools' => 'Tools',
        'resend_sales_to_erp' => 'Resend Sales to ERP',
        'erp_resend_log' => 'ERP Resend Log',
        'daily_item_broadcast' => 'Daily Item Broadcast',
        'daily_item_broadcast_history' => 'Daily Item Broadcast History',
        'force_posdatagen' => 'Force Posdatagen',
        'kill_pos' => 'Kill POS',
        'rollouts' => 'Rollouts',
        'rollout_plans' => 'Rollout Plans',
        'rollout_servers' => 'Rollout Servers',
        'rollout_pos' => 'Rollout POS',
        'rollout_scripts' => 'Version Scripts',
        'rollout_settings' => 'Rollout Settings',

        // Campaigns Menu (additional)
        'simulate_basket' => 'Simulate Basket',

        // Entities Menu (additional)
        'workstation_types' => 'Workstation Types',

        // Monitoring Menu (additional; live menu key, "realtime" above is unused)
        'real_time' => 'Real Time',

        // Admin Menu (additional; live menu key is lowercase)
        'menu' => 'Menu',
    ],
    'prev'                   => 'Prev',
    'next'                   => 'Next',
    'quick_create'           => 'Quick create',
    'yes'  => 'Yes',
    'no' => 'No',
    'activated'  => 'Activated',
    'disabled' => 'Disabled',
    'error' => 'Error',
    'success' => 'Success',
];
