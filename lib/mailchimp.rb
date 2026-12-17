# frozen_string_literal: true

# Copyright © 2026 Intuit Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# SPDX-License-Identifier: Apache-2.0

require "json"
require "net/http"
require "securerandom"
require "time"

require_relative "mailchimp/version"
require_relative "mailchimp/internal/json/serializable"
require_relative "mailchimp/internal/types/type"
require_relative "mailchimp/internal/types/utils"
require_relative "mailchimp/internal/types/union"
require_relative "mailchimp/internal/errors/constraint_error"
require_relative "mailchimp/internal/errors/type_error"
require_relative "mailchimp/internal/http/base_request"
require_relative "mailchimp/internal/json/request"
require_relative "mailchimp/internal/http/raw_client"
require_relative "mailchimp/internal/multipart/multipart_encoder"
require_relative "mailchimp/internal/multipart/multipart_form_data_part"
require_relative "mailchimp/internal/multipart/multipart_form_data"
require_relative "mailchimp/internal/multipart/multipart_request"
require_relative "mailchimp/internal/types/model/field"
require_relative "mailchimp/internal/types/model"
require_relative "mailchimp/internal/types/array"
require_relative "mailchimp/internal/types/boolean"
require_relative "mailchimp/internal/types/enum"
require_relative "mailchimp/internal/types/hash"
require_relative "mailchimp/internal/types/unknown"
require_relative "mailchimp/errors/api_error"
require_relative "mailchimp/errors/response_error"
require_relative "mailchimp/errors/client_error"
require_relative "mailchimp/errors/redirect_error"
require_relative "mailchimp/errors/server_error"
require_relative "mailchimp/errors/timeout_error"
require_relative "mailchimp/internal/iterators/item_iterator"
require_relative "mailchimp/internal/iterators/cursor_item_iterator"
require_relative "mailchimp/internal/iterators/offset_item_iterator"
require_relative "mailchimp/internal/iterators/cursor_page_iterator"
require_relative "mailchimp/internal/iterators/offset_page_iterator"
require_relative "mailchimp/errors/connection_error"
require_relative "mailchimp/client"
require_relative "mailchimp/root/client"
require_relative "mailchimp/root/types/list_root_request"
require_relative "mailchimp/account_exports/client"
require_relative "mailchimp/account_exports/types/list_account_exports_request"
require_relative "mailchimp/account_exports/types/create_account_exports_request"
require_relative "mailchimp/account_exports/types/get_account_exports_request"
require_relative "mailchimp/activity_feed/client"
require_relative "mailchimp/activity_feed/types/list_chimp_chatter_activity_feed_request"
require_relative "mailchimp/audiences/client"
require_relative "mailchimp/audiences/types/get_audience_contact_list_request"
require_relative "mailchimp/audiences/types/create_audience_contact_request"
require_relative "mailchimp/audiences/types/get_audience_contact_request"
require_relative "mailchimp/audiences/types/delete_audience_contact_request"
require_relative "mailchimp/audiences/types/patch_audience_contact_request"
require_relative "mailchimp/audiences/types/post_audiences_contacts_actions_archive_request"
require_relative "mailchimp/audiences/types/post_audiences_contacts_actions_forget_request"
require_relative "mailchimp/segments/client"
require_relative "mailchimp/segments/types/get_segment_list_request"
require_relative "mailchimp/segments/types/create_segment_request"
require_relative "mailchimp/segments/types/get_segment_request"
require_relative "mailchimp/segments/types/delete_segment_request"
require_relative "mailchimp/segments/types/update_segment_request"
require_relative "mailchimp/segments/types/create_segment_snapshot_request"
require_relative "mailchimp/segments/types/get_segment_snapshot_request"
require_relative "mailchimp/segments/types/get_segment_snapshot_contact_id_list_request"
require_relative "mailchimp/segments/types/get_segment_count_request"
require_relative "mailchimp/authorized_apps/client"
require_relative "mailchimp/authorized_apps/types/list_authorized_apps_request"
require_relative "mailchimp/authorized_apps/types/get_authorized_apps_request"
require_relative "mailchimp/automations/client"
require_relative "mailchimp/automations/types/list_automations_request"
require_relative "mailchimp/automations/types/create_automations_request"
require_relative "mailchimp/automations/types/get_automations_request"
require_relative "mailchimp/automations/types/create_action_archive_automations_request"
require_relative "mailchimp/automations/types/create_action_pause_all_email_automations_request"
require_relative "mailchimp/automations/types/create_action_start_all_email_automations_request"
require_relative "mailchimp/automations/types/list_emails_automations_request"
require_relative "mailchimp/automations/types/get_email_automations_request"
require_relative "mailchimp/automations/types/delete_email_automations_request"
require_relative "mailchimp/automations/types/update_email_automations_request"
require_relative "mailchimp/automations/types/create_email_action_pause_automations_request"
require_relative "mailchimp/automations/types/create_email_action_start_automations_request"
require_relative "mailchimp/automations/types/list_email_queue_automations_request"
require_relative "mailchimp/automations/types/create_email_queue_automations_request"
require_relative "mailchimp/automations/types/get_email_queue_automations_request"
require_relative "mailchimp/automations/types/list_removed_subscribers_automations_request"
require_relative "mailchimp/automations/types/create_removed_subscriber_automations_request"
require_relative "mailchimp/automations/types/get_removed_subscriber_automations_request"
require_relative "mailchimp/batch_webhooks/client"
require_relative "mailchimp/batch_webhooks/types/list_batch_webhooks_request"
require_relative "mailchimp/batch_webhooks/types/create_batch_webhooks_request"
require_relative "mailchimp/batch_webhooks/types/get_batch_webhooks_request"
require_relative "mailchimp/batch_webhooks/types/delete_batch_webhooks_request"
require_relative "mailchimp/batch_webhooks/types/update_batch_webhooks_request"
require_relative "mailchimp/batches/client"
require_relative "mailchimp/batches/types/list_batches_request"
require_relative "mailchimp/batches/types/create_batches_request"
require_relative "mailchimp/batches/types/get_batches_request"
require_relative "mailchimp/batches/types/delete_batches_request"
require_relative "mailchimp/campaign_folders/client"
require_relative "mailchimp/campaign_folders/types/list_campaign_folders_request"
require_relative "mailchimp/campaign_folders/types/create_campaign_folders_request"
require_relative "mailchimp/campaign_folders/types/get_campaign_folders_request"
require_relative "mailchimp/campaign_folders/types/delete_campaign_folders_request"
require_relative "mailchimp/campaign_folders/types/update_campaign_folders_request"
require_relative "mailchimp/campaigns/client"
require_relative "mailchimp/campaigns/types/list_campaigns_request"
require_relative "mailchimp/campaigns/types/create_campaigns_request"
require_relative "mailchimp/campaigns/types/get_campaigns_request"
require_relative "mailchimp/campaigns/types/delete_campaigns_request"
require_relative "mailchimp/campaigns/types/update_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_cancel_send_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_create_resend_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_pause_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_replicate_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_resume_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_schedule_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_send_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_test_campaigns_request"
require_relative "mailchimp/campaigns/types/create_action_unschedule_campaigns_request"
require_relative "mailchimp/campaigns/types/get_content_campaigns_request"
require_relative "mailchimp/campaigns/types/upsert_content_campaigns_request"
require_relative "mailchimp/campaigns/types/list_feedback_campaigns_request"
require_relative "mailchimp/campaigns/types/create_feedback_campaigns_request"
require_relative "mailchimp/campaigns/types/get_feedback_campaigns_request"
require_relative "mailchimp/campaigns/types/delete_feedback_campaigns_request"
require_relative "mailchimp/campaigns/types/update_feedback_campaigns_request"
require_relative "mailchimp/campaigns/types/list_send_checklist_campaigns_request"
require_relative "mailchimp/connected_sites/client"
require_relative "mailchimp/connected_sites/types/list_connected_sites_request"
require_relative "mailchimp/connected_sites/types/create_connected_sites_request"
require_relative "mailchimp/connected_sites/types/get_connected_sites_request"
require_relative "mailchimp/connected_sites/types/delete_connected_sites_request"
require_relative "mailchimp/connected_sites/types/patch_connected_sites_id_request"
require_relative "mailchimp/connected_sites/types/create_action_verify_script_installation_connected_sites_request"
require_relative "mailchimp/connected_sites/types/post_connected_sites_id_actions_enable_pixel_request"
require_relative "mailchimp/connected_sites/types/post_connected_sites_id_actions_disable_pixel_request"
require_relative "mailchimp/conversations/client"
require_relative "mailchimp/conversations/types/list_conversations_request"
require_relative "mailchimp/conversations/types/get_conversations_request"
require_relative "mailchimp/conversations/types/list_messages_conversations_request"
require_relative "mailchimp/conversations/types/get_message_conversations_request"
require_relative "mailchimp/customer_journeys/client"
require_relative "mailchimp/customer_journeys/types/create_journey_step_action_trigger_customer_journeys_request"
require_relative "mailchimp/ecommerce/client"
require_relative "mailchimp/ecommerce/types/list_orders_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_stores_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_carts_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_cart_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_cart_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_cart_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_cart_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_cart_lines_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_cart_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_cart_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_cart_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_cart_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_customers_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_customer_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_customer_ecommerce_request"
require_relative "mailchimp/ecommerce/types/upsert_store_customer_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_customer_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_customer_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_orders_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_order_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_order_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_order_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_order_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_order_lines_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_order_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_order_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_order_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_order_line_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_products_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_product_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_product_ecommerce_request"
require_relative "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_product_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_product_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_product_images_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_product_image_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_product_image_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_product_image_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_product_image_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_product_variants_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_product_variant_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_product_variant_ecommerce_request"
require_relative "mailchimp/ecommerce/types/upsert_store_product_variant_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_product_variant_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_product_variant_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_promo_rules_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_promo_rule_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_promo_rule_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request"
require_relative "mailchimp/ecommerce/types/list_store_promo_rule_promo_codes_ecommerce_request"
require_relative "mailchimp/ecommerce/types/create_store_promo_rule_promo_code_ecommerce_request"
require_relative "mailchimp/ecommerce/types/get_store_promo_rule_promo_code_ecommerce_request"
require_relative "mailchimp/ecommerce/types/delete_store_promo_rule_promo_code_ecommerce_request"
require_relative "mailchimp/ecommerce/types/update_store_promo_rule_promo_code_ecommerce_request"
require_relative "mailchimp/facebook_ads/client"
require_relative "mailchimp/facebook_ads/types/list_facebook_ads_request"
require_relative "mailchimp/facebook_ads/types/get_facebook_ads_request"
require_relative "mailchimp/file_manager/client"
require_relative "mailchimp/file_manager/types/list_files_file_manager_request"
require_relative "mailchimp/file_manager/types/create_file_file_manager_request"
require_relative "mailchimp/file_manager/types/get_file_file_manager_request"
require_relative "mailchimp/file_manager/types/delete_file_file_manager_request"
require_relative "mailchimp/file_manager/types/update_file_file_manager_request"
require_relative "mailchimp/file_manager/types/list_folders_file_manager_request"
require_relative "mailchimp/file_manager/types/create_folder_file_manager_request"
require_relative "mailchimp/file_manager/types/get_folder_file_manager_request"
require_relative "mailchimp/file_manager/types/delete_folder_file_manager_request"
require_relative "mailchimp/file_manager/types/update_folder_file_manager_request"
require_relative "mailchimp/file_manager/types/list_folder_files_file_manager_request"
require_relative "mailchimp/landing_pages/client"
require_relative "mailchimp/landing_pages/types/list_landing_pages_request"
require_relative "mailchimp/landing_pages/types/create_landing_pages_request"
require_relative "mailchimp/landing_pages/types/get_landing_pages_request"
require_relative "mailchimp/landing_pages/types/delete_landing_pages_request"
require_relative "mailchimp/landing_pages/types/update_landing_pages_request"
require_relative "mailchimp/landing_pages/types/create_action_publish_landing_pages_request"
require_relative "mailchimp/landing_pages/types/create_action_unpublish_landing_pages_request"
require_relative "mailchimp/landing_pages/types/list_content_landing_pages_request"
require_relative "mailchimp/lists/client"
require_relative "mailchimp/lists/types/list_lists_request"
require_relative "mailchimp/lists/types/create_lists_request"
require_relative "mailchimp/lists/types/get_lists_request"
require_relative "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request"
require_relative "mailchimp/lists/types/delete_lists_request"
require_relative "mailchimp/lists/types/update_lists_request"
require_relative "mailchimp/lists/types/list_abuse_reports_lists_request"
require_relative "mailchimp/lists/types/get_abuse_report_lists_request"
require_relative "mailchimp/lists/types/list_activity_lists_request"
require_relative "mailchimp/lists/types/list_clients_lists_request"
require_relative "mailchimp/lists/types/list_growth_history_lists_request"
require_relative "mailchimp/lists/types/get_growth_history_lists_request"
require_relative "mailchimp/lists/types/list_interest_categories_lists_request"
require_relative "mailchimp/lists/types/create_interest_category_lists_request"
require_relative "mailchimp/lists/types/get_interest_category_lists_request"
require_relative "mailchimp/lists/types/delete_interest_category_lists_request"
require_relative "mailchimp/lists/types/update_interest_category_lists_request"
require_relative "mailchimp/lists/types/list_interest_category_interests_lists_request"
require_relative "mailchimp/lists/types/create_interest_category_interest_lists_request"
require_relative "mailchimp/lists/types/get_interest_category_interest_lists_request"
require_relative "mailchimp/lists/types/delete_interest_category_interest_lists_request"
require_relative "mailchimp/lists/types/update_interest_category_interest_lists_request"
require_relative "mailchimp/lists/types/list_locations_lists_request"
require_relative "mailchimp/lists/types/list_members_lists_request"
require_relative "mailchimp/lists/types/create_member_lists_request"
require_relative "mailchimp/lists/types/get_member_lists_request"
require_relative "mailchimp/lists/types/upsert_member_lists_request"
require_relative "mailchimp/lists/types/delete_member_lists_request"
require_relative "mailchimp/lists/types/update_member_lists_request"
require_relative "mailchimp/lists/types/create_member_action_delete_permanent_lists_request"
require_relative "mailchimp/lists/types/list_member_activity_lists_request"
require_relative "mailchimp/lists/types/list_member_activity_feed_lists_request"
require_relative "mailchimp/lists/types/list_member_events_lists_request"
require_relative "mailchimp/lists/types/create_member_event_lists_request"
require_relative "mailchimp/lists/types/list_member_goals_lists_request"
require_relative "mailchimp/lists/types/list_member_notes_lists_request"
require_relative "mailchimp/lists/types/create_member_note_lists_request"
require_relative "mailchimp/lists/types/get_member_note_lists_request"
require_relative "mailchimp/lists/types/delete_member_note_lists_request"
require_relative "mailchimp/lists/types/update_member_note_lists_request"
require_relative "mailchimp/lists/types/list_member_tags_lists_request"
require_relative "mailchimp/lists/types/create_member_tag_lists_request"
require_relative "mailchimp/lists/types/list_merge_fields_lists_request"
require_relative "mailchimp/lists/types/create_merge_field_lists_request"
require_relative "mailchimp/lists/types/get_merge_field_lists_request"
require_relative "mailchimp/lists/types/delete_merge_field_lists_request"
require_relative "mailchimp/lists/types/update_merge_field_lists_request"
require_relative "mailchimp/lists/types/list_segments_lists_request"
require_relative "mailchimp/lists/types/create_segment_lists_request"
require_relative "mailchimp/lists/types/get_segment_lists_request"
require_relative "mailchimp/lists/types/batch_add_or_remove_members_lists_request"
require_relative "mailchimp/lists/types/delete_segment_lists_request"
require_relative "mailchimp/lists/types/update_segment_lists_request"
require_relative "mailchimp/lists/types/list_segment_members_lists_request"
require_relative "mailchimp/lists/types/create_segment_member_lists_request"
require_relative "mailchimp/lists/types/delete_segment_member_lists_request"
require_relative "mailchimp/lists/types/list_signup_forms_lists_request"
require_relative "mailchimp/lists/types/create_signup_form_lists_request"
require_relative "mailchimp/lists/types/list_surveys_lists_request"
require_relative "mailchimp/lists/types/create_survey_lists_request"
require_relative "mailchimp/lists/types/get_survey_lists_request"
require_relative "mailchimp/lists/types/delete_survey_lists_request"
require_relative "mailchimp/lists/types/update_survey_lists_request"
require_relative "mailchimp/lists/types/create_list_survey_action_replicate_lists_request"
require_relative "mailchimp/lists/types/list_tag_search_lists_request"
require_relative "mailchimp/lists/types/list_webhooks_lists_request"
require_relative "mailchimp/lists/types/create_webhook_lists_request"
require_relative "mailchimp/lists/types/get_webhook_lists_request"
require_relative "mailchimp/lists/types/delete_webhook_lists_request"
require_relative "mailchimp/lists/types/update_webhook_lists_request"
require_relative "mailchimp/surveys/client"
require_relative "mailchimp/surveys/types/create_list_survey_action_create_email_surveys_request"
require_relative "mailchimp/surveys/types/create_list_survey_action_publish_surveys_request"
require_relative "mailchimp/surveys/types/create_list_survey_action_unpublish_surveys_request"
require_relative "mailchimp/ping/client"
require_relative "mailchimp/reporting/client"
require_relative "mailchimp/reporting/types/list_facebook_ads_reporting_request"
require_relative "mailchimp/reporting/types/get_facebook_ad_reporting_request"
require_relative "mailchimp/reporting/types/list_facebook_ad_ecommerce_product_activity_reporting_request"
require_relative "mailchimp/reporting/types/list_landing_pages_reporting_request"
require_relative "mailchimp/reporting/types/get_landing_page_reporting_request"
require_relative "mailchimp/reporting/types/list_surveys_reporting_request"
require_relative "mailchimp/reporting/types/get_survey_reporting_request"
require_relative "mailchimp/reporting/types/list_survey_questions_reporting_request"
require_relative "mailchimp/reporting/types/get_survey_question_reporting_request"
require_relative "mailchimp/reporting/types/list_survey_question_answers_reporting_request"
require_relative "mailchimp/reporting/types/list_survey_responses_reporting_request"
require_relative "mailchimp/reporting/types/get_survey_respons_reporting_request"
require_relative "mailchimp/reports/client"
require_relative "mailchimp/reports/types/list_reports_request"
require_relative "mailchimp/reports/types/get_reports_request"
require_relative "mailchimp/reports/types/list_abuse_reports_reports_request"
require_relative "mailchimp/reports/types/get_abuse_report_reports_request"
require_relative "mailchimp/reports/types/list_advice_reports_request"
require_relative "mailchimp/reports/types/list_click_details_reports_request"
require_relative "mailchimp/reports/types/get_click_detail_reports_request"
require_relative "mailchimp/reports/types/list_click_detail_members_reports_request"
require_relative "mailchimp/reports/types/get_click_detail_member_reports_request"
require_relative "mailchimp/reports/types/list_domain_performance_reports_request"
require_relative "mailchimp/reports/types/list_ecommerce_product_activity_reports_request"
require_relative "mailchimp/reports/types/list_eepurl_reports_request"
require_relative "mailchimp/reports/types/list_email_activity_reports_request"
require_relative "mailchimp/reports/types/get_email_activity_reports_request"
require_relative "mailchimp/reports/types/list_locations_reports_request"
require_relative "mailchimp/reports/types/list_open_details_reports_request"
require_relative "mailchimp/reports/types/get_open_detail_reports_request"
require_relative "mailchimp/reports/types/list_sent_to_reports_request"
require_relative "mailchimp/reports/types/get_sent_to_reports_request"
require_relative "mailchimp/reports/types/list_sub_reports_reports_request"
require_relative "mailchimp/reports/types/list_unsubscribed_reports_request"
require_relative "mailchimp/reports/types/get_unsubscribed_reports_request"
require_relative "mailchimp/search_campaigns/client"
require_relative "mailchimp/search_campaigns/types/list_search_campaigns_request"
require_relative "mailchimp/sms_campaigns/client"
require_relative "mailchimp/sms_campaigns/types/list_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/create_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/get_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/delete_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/update_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/create_action_cancel_send_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/create_action_schedule_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/create_action_send_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/get_content_sms_campaigns_request"
require_relative "mailchimp/sms_campaigns/types/upsert_content_sms_campaigns_request"
require_relative "mailchimp/search_members/client"
require_relative "mailchimp/search_members/types/list_search_members_request"
require_relative "mailchimp/template_folders/client"
require_relative "mailchimp/template_folders/types/list_template_folders_request"
require_relative "mailchimp/template_folders/types/create_template_folders_request"
require_relative "mailchimp/template_folders/types/get_template_folders_request"
require_relative "mailchimp/template_folders/types/delete_template_folders_request"
require_relative "mailchimp/template_folders/types/update_template_folders_request"
require_relative "mailchimp/templates/client"
require_relative "mailchimp/templates/types/list_templates_request"
require_relative "mailchimp/templates/types/create_templates_request"
require_relative "mailchimp/templates/types/get_templates_request"
require_relative "mailchimp/templates/types/delete_templates_request"
require_relative "mailchimp/templates/types/update_templates_request"
require_relative "mailchimp/templates/types/list_default_content_templates_request"
require_relative "mailchimp/verified_domains/client"
require_relative "mailchimp/verified_domains/types/create_verified_domains_request"
require_relative "mailchimp/verified_domains/types/get_verified_domains_request"
require_relative "mailchimp/verified_domains/types/delete_verified_domains_request"
require_relative "mailchimp/verified_domains/types/create_action_verify_verified_domains_request"
require_relative "mailchimp/environment"

module Mailchimp
  module Root
    module Types
      autoload :ListRootResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/root/types/list_root_response_links_item_method")
      autoload :ListRootResponseLinksItem, ::File.join(__dir__, "mailchimp/root/types/list_root_response_links_item")
      autoload :ListRootResponseContact, ::File.join(__dir__, "mailchimp/root/types/list_root_response_contact")
      autoload :ListRootResponseFirstPaymentOne, ::File.join(__dir__, "mailchimp/root/types/list_root_response_first_payment_one")
      autoload :ListRootResponseFirstPayment, ::File.join(__dir__, "mailchimp/root/types/list_root_response_first_payment")
      autoload :ListRootResponseIndustryStats, ::File.join(__dir__, "mailchimp/root/types/list_root_response_industry_stats")
      autoload :ListRootResponsePricingPlanType, ::File.join(__dir__, "mailchimp/root/types/list_root_response_pricing_plan_type")
      autoload :ListRootResponse, ::File.join(__dir__, "mailchimp/root/types/list_root_response")
    end
  end

  module AccountExports
    module Types
      autoload :ListAccountExportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/account_exports/types/list_account_exports_response_links_item_method")
      autoload :ListAccountExportsResponseLinksItem, ::File.join(__dir__, "mailchimp/account_exports/types/list_account_exports_response_links_item")
      autoload :ListAccountExportsResponseExportsItemLinksItemMethod, ::File.join(__dir__, "mailchimp/account_exports/types/list_account_exports_response_exports_item_links_item_method")
      autoload :ListAccountExportsResponseExportsItemLinksItem, ::File.join(__dir__, "mailchimp/account_exports/types/list_account_exports_response_exports_item_links_item")
      autoload :ListAccountExportsResponseExportsItem, ::File.join(__dir__, "mailchimp/account_exports/types/list_account_exports_response_exports_item")
      autoload :ListAccountExportsResponse, ::File.join(__dir__, "mailchimp/account_exports/types/list_account_exports_response")
      autoload :CreateAccountExportsRequestIncludeStagesItem, ::File.join(__dir__, "mailchimp/account_exports/types/create_account_exports_request_include_stages_item")
      autoload :CreateAccountExportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/account_exports/types/create_account_exports_response_links_item_method")
      autoload :CreateAccountExportsResponseLinksItem, ::File.join(__dir__, "mailchimp/account_exports/types/create_account_exports_response_links_item")
      autoload :CreateAccountExportsResponse, ::File.join(__dir__, "mailchimp/account_exports/types/create_account_exports_response")
      autoload :GetAccountExportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/account_exports/types/get_account_exports_response_links_item_method")
      autoload :GetAccountExportsResponseLinksItem, ::File.join(__dir__, "mailchimp/account_exports/types/get_account_exports_response_links_item")
      autoload :GetAccountExportsResponse, ::File.join(__dir__, "mailchimp/account_exports/types/get_account_exports_response")
    end
  end

  module ActivityFeed
    module Types
      autoload :ListActivityFeedResponseItemMethod, ::File.join(__dir__, "mailchimp/activity_feed/types/list_activity_feed_response_item_method")
      autoload :ListActivityFeedResponseItem, ::File.join(__dir__, "mailchimp/activity_feed/types/list_activity_feed_response_item")
      autoload :ListChimpChatterActivityFeedResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/activity_feed/types/list_chimp_chatter_activity_feed_response_links_item_method")
      autoload :ListChimpChatterActivityFeedResponseLinksItem, ::File.join(__dir__, "mailchimp/activity_feed/types/list_chimp_chatter_activity_feed_response_links_item")
      autoload :ListChimpChatterActivityFeedResponseChimpChatterItemType, ::File.join(__dir__, "mailchimp/activity_feed/types/list_chimp_chatter_activity_feed_response_chimp_chatter_item_type")
      autoload :ListChimpChatterActivityFeedResponseChimpChatterItem, ::File.join(__dir__, "mailchimp/activity_feed/types/list_chimp_chatter_activity_feed_response_chimp_chatter_item")
      autoload :ListChimpChatterActivityFeedResponse, ::File.join(__dir__, "mailchimp/activity_feed/types/list_chimp_chatter_activity_feed_response")
    end
  end

  module Audiences
    module Types
      autoload :GetAudienceContactListRequestSortField, ::File.join(__dir__, "mailchimp/audiences/types/get_audience_contact_list_request_sort_field")
      autoload :GetAudienceContactListRequestSortDir, ::File.join(__dir__, "mailchimp/audiences/types/get_audience_contact_list_request_sort_dir")
      autoload :GetAudienceContactListResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/audiences/types/get_audience_contact_list_response_links_item_method")
      autoload :GetAudienceContactListResponseLinksItem, ::File.join(__dir__, "mailchimp/audiences/types/get_audience_contact_list_response_links_item")
      autoload :GetAudienceContactListResponse, ::File.join(__dir__, "mailchimp/audiences/types/get_audience_contact_list_response")
      autoload :CreateAudienceContactRequestMergeFieldValidationMode, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_merge_field_validation_mode")
      autoload :CreateAudienceContactRequestDataMode, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_data_mode")
      autoload :CreateAudienceContactRequestEmailChannelMarketingConsentStatus, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_email_channel_marketing_consent_status")
      autoload :CreateAudienceContactRequestEmailChannelMarketingConsent, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_email_channel_marketing_consent")
      autoload :CreateAudienceContactRequestEmailChannel, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_email_channel")
      autoload :CreateAudienceContactRequestMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_merge_fields_value_addr1")
      autoload :CreateAudienceContactRequestMergeFieldsValue, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_merge_fields_value")
      autoload :CreateAudienceContactRequestSmsChannelMarketingConsentSource, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_sms_channel_marketing_consent_source")
      autoload :CreateAudienceContactRequestSmsChannelMarketingConsentStatus, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_sms_channel_marketing_consent_status")
      autoload :CreateAudienceContactRequestSmsChannelMarketingConsent, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_sms_channel_marketing_consent")
      autoload :CreateAudienceContactRequestSmsChannel, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_sms_channel")
      autoload :CreateAudienceContactRequestTagsItemNameStatus, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_tags_item_name_status")
      autoload :CreateAudienceContactRequestTagsItemName, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_tags_item_name")
      autoload :CreateAudienceContactRequestTagsItem, ::File.join(__dir__, "mailchimp/audiences/types/create_audience_contact_request_tags_item")
      autoload :PatchAudienceContactRequestMergeFieldValidationMode, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_merge_field_validation_mode")
      autoload :PatchAudienceContactRequestDataMode, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_data_mode")
      autoload :PatchAudienceContactRequestEmailChannelMarketingConsentSource, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_email_channel_marketing_consent_source")
      autoload :PatchAudienceContactRequestEmailChannelMarketingConsentStatus, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_email_channel_marketing_consent_status")
      autoload :PatchAudienceContactRequestEmailChannelMarketingConsent, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_email_channel_marketing_consent")
      autoload :PatchAudienceContactRequestEmailChannel, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_email_channel")
      autoload :PatchAudienceContactRequestMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_merge_fields_value_addr1")
      autoload :PatchAudienceContactRequestMergeFieldsValue, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_merge_fields_value")
      autoload :PatchAudienceContactRequestSmsChannelMarketingConsentSource, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_sms_channel_marketing_consent_source")
      autoload :PatchAudienceContactRequestSmsChannelMarketingConsentStatus, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_sms_channel_marketing_consent_status")
      autoload :PatchAudienceContactRequestSmsChannelMarketingConsent, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_sms_channel_marketing_consent")
      autoload :PatchAudienceContactRequestSmsChannel, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_sms_channel")
      autoload :PatchAudienceContactRequestTagsItemNameStatus, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_tags_item_name_status")
      autoload :PatchAudienceContactRequestTagsItemName, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_tags_item_name")
      autoload :PatchAudienceContactRequestTagsItem, ::File.join(__dir__, "mailchimp/audiences/types/patch_audience_contact_request_tags_item")
    end
  end

  module Types
    autoload :AudiencesContactEmailChannelEffectiveSubscriptionStatusValue, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel_effective_subscription_status_value")
    autoload :AudiencesContactEmailChannelEffectiveSubscriptionStatus, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel_effective_subscription_status")
    autoload :AudiencesContactEmailChannelMarketingConsentSource, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel_marketing_consent_source")
    autoload :AudiencesContactEmailChannelMarketingConsentStatus, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel_marketing_consent_status")
    autoload :AudiencesContactEmailChannelMarketingConsent, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel_marketing_consent")
    autoload :AudiencesContactEmailChannelSource, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel_source")
    autoload :AudiencesContactEmailChannel, ::File.join(__dir__, "mailchimp/types/audiences_contact_email_channel")
    autoload :AudiencesContactLanguage, ::File.join(__dir__, "mailchimp/types/audiences_contact_language")
    autoload :AudiencesContactMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/audiences_contact_merge_fields_value_addr1")
    autoload :AudiencesContactMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/audiences_contact_merge_fields_value")
    autoload :AudiencesContactSmsChannelEffectiveSubscriptionStatusValue, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel_effective_subscription_status_value")
    autoload :AudiencesContactSmsChannelEffectiveSubscriptionStatus, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel_effective_subscription_status")
    autoload :AudiencesContactSmsChannelMarketingConsentSource, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel_marketing_consent_source")
    autoload :AudiencesContactSmsChannelMarketingConsentStatus, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel_marketing_consent_status")
    autoload :AudiencesContactSmsChannelMarketingConsent, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel_marketing_consent")
    autoload :AudiencesContactSmsChannelSource, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel_source")
    autoload :AudiencesContactSmsChannel, ::File.join(__dir__, "mailchimp/types/audiences_contact_sms_channel")
    autoload :AudiencesContactSource, ::File.join(__dir__, "mailchimp/types/audiences_contact_source")
    autoload :AudiencesContactStatus, ::File.join(__dir__, "mailchimp/types/audiences_contact_status")
    autoload :AudiencesContact, ::File.join(__dir__, "mailchimp/types/audiences_contact")
    autoload :SegmentTypeItemAimField, ::File.join(__dir__, "mailchimp/types/segment_type_item_aim_field")
    autoload :SegmentTypeItemAimOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_aim_op")
    autoload :SegmentTypeItemAim, ::File.join(__dir__, "mailchimp/types/segment_type_item_aim")
    autoload :SegmentTypeItemAutomationField, ::File.join(__dir__, "mailchimp/types/segment_type_item_automation_field")
    autoload :SegmentTypeItemAutomationOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_automation_op")
    autoload :SegmentTypeItemAutomation, ::File.join(__dir__, "mailchimp/types/segment_type_item_automation")
    autoload :SegmentTypeItemCampaignPollField, ::File.join(__dir__, "mailchimp/types/segment_type_item_campaign_poll_field")
    autoload :SegmentTypeItemCampaignPollOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_campaign_poll_op")
    autoload :SegmentTypeItemCampaignPoll, ::File.join(__dir__, "mailchimp/types/segment_type_item_campaign_poll")
    autoload :SegmentTypeItemConversationField, ::File.join(__dir__, "mailchimp/types/segment_type_item_conversation_field")
    autoload :SegmentTypeItemConversationOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_conversation_op")
    autoload :SegmentTypeItemConversation, ::File.join(__dir__, "mailchimp/types/segment_type_item_conversation")
    autoload :SegmentTypeItemDateField, ::File.join(__dir__, "mailchimp/types/segment_type_item_date_field")
    autoload :SegmentTypeItemDateOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_date_op")
    autoload :SegmentTypeItemDate, ::File.join(__dir__, "mailchimp/types/segment_type_item_date")
    autoload :SegmentTypeItemEmailClientField, ::File.join(__dir__, "mailchimp/types/segment_type_item_email_client_field")
    autoload :SegmentTypeItemEmailClientOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_email_client_op")
    autoload :SegmentTypeItemEmailClient, ::File.join(__dir__, "mailchimp/types/segment_type_item_email_client")
    autoload :SegmentTypeItemLanguageField, ::File.join(__dir__, "mailchimp/types/segment_type_item_language_field")
    autoload :SegmentTypeItemLanguageOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_language_op")
    autoload :SegmentTypeItemLanguage, ::File.join(__dir__, "mailchimp/types/segment_type_item_language")
    autoload :SegmentTypeItemMemberRatingField, ::File.join(__dir__, "mailchimp/types/segment_type_item_member_rating_field")
    autoload :SegmentTypeItemMemberRatingOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_member_rating_op")
    autoload :SegmentTypeItemMemberRatingValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_member_rating_value")
    autoload :SegmentTypeItemMemberRating, ::File.join(__dir__, "mailchimp/types/segment_type_item_member_rating")
    autoload :SegmentTypeItemSignupSourceField, ::File.join(__dir__, "mailchimp/types/segment_type_item_signup_source_field")
    autoload :SegmentTypeItemSignupSourceOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_signup_source_op")
    autoload :SegmentTypeItemSignupSource, ::File.join(__dir__, "mailchimp/types/segment_type_item_signup_source")
    autoload :SegmentTypeItemSurveyMonkeyField, ::File.join(__dir__, "mailchimp/types/segment_type_item_survey_monkey_field")
    autoload :SegmentTypeItemSurveyMonkeyOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_survey_monkey_op")
    autoload :SegmentTypeItemSurveyMonkey, ::File.join(__dir__, "mailchimp/types/segment_type_item_survey_monkey")
    autoload :SegmentTypeItemVipField, ::File.join(__dir__, "mailchimp/types/segment_type_item_vip_field")
    autoload :SegmentTypeItemVipOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_vip_op")
    autoload :SegmentTypeItemVip, ::File.join(__dir__, "mailchimp/types/segment_type_item_vip")
    autoload :SegmentTypeItemInterestsOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_interests_op")
    autoload :SegmentTypeItemInterests, ::File.join(__dir__, "mailchimp/types/segment_type_item_interests")
    autoload :SegmentTypeItemEcommCategoryField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_category_field")
    autoload :SegmentTypeItemEcommCategoryOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_category_op")
    autoload :SegmentTypeItemEcommCategory, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_category")
    autoload :SegmentTypeItemEcommNumberField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_number_field")
    autoload :SegmentTypeItemEcommNumberOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_number_op")
    autoload :SegmentTypeItemEcommNumberValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_number_value")
    autoload :SegmentTypeItemEcommNumber, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_number")
    autoload :SegmentTypeItemEcommPurchasedField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_purchased_field")
    autoload :SegmentTypeItemEcommPurchasedOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_purchased_op")
    autoload :SegmentTypeItemEcommPurchased, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_purchased")
    autoload :SegmentTypeItemEcommSpentField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_spent_field")
    autoload :SegmentTypeItemEcommSpentOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_spent_op")
    autoload :SegmentTypeItemEcommSpentValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_spent_value")
    autoload :SegmentTypeItemEcommSpent, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_spent")
    autoload :SegmentTypeItemEcommStoreField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_store_field")
    autoload :SegmentTypeItemEcommStoreOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_store_op")
    autoload :SegmentTypeItemEcommStore, ::File.join(__dir__, "mailchimp/types/segment_type_item_ecomm_store")
    autoload :SegmentTypeItemGoalActivityField, ::File.join(__dir__, "mailchimp/types/segment_type_item_goal_activity_field")
    autoload :SegmentTypeItemGoalActivityOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_goal_activity_op")
    autoload :SegmentTypeItemGoalActivity, ::File.join(__dir__, "mailchimp/types/segment_type_item_goal_activity")
    autoload :SegmentTypeItemGoalTimestampField, ::File.join(__dir__, "mailchimp/types/segment_type_item_goal_timestamp_field")
    autoload :SegmentTypeItemGoalTimestampOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_goal_timestamp_op")
    autoload :SegmentTypeItemGoalTimestamp, ::File.join(__dir__, "mailchimp/types/segment_type_item_goal_timestamp")
    autoload :SegmentTypeItemFuzzySegmentField, ::File.join(__dir__, "mailchimp/types/segment_type_item_fuzzy_segment_field")
    autoload :SegmentTypeItemFuzzySegmentOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_fuzzy_segment_op")
    autoload :SegmentTypeItemFuzzySegmentValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_fuzzy_segment_value")
    autoload :SegmentTypeItemFuzzySegment, ::File.join(__dir__, "mailchimp/types/segment_type_item_fuzzy_segment")
    autoload :SegmentTypeItemStaticSegmentField, ::File.join(__dir__, "mailchimp/types/segment_type_item_static_segment_field")
    autoload :SegmentTypeItemStaticSegmentOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_static_segment_op")
    autoload :SegmentTypeItemStaticSegmentValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_static_segment_value")
    autoload :SegmentTypeItemStaticSegment, ::File.join(__dir__, "mailchimp/types/segment_type_item_static_segment")
    autoload :SegmentTypeItemIPGeoCountryStateField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_country_state_field")
    autoload :SegmentTypeItemIPGeoCountryStateOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_country_state_op")
    autoload :SegmentTypeItemIPGeoCountryState, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_country_state")
    autoload :SegmentTypeItemIPGeoInField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_in_field")
    autoload :SegmentTypeItemIPGeoInOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_in_op")
    autoload :SegmentTypeItemIPGeoIn, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_in")
    autoload :SegmentTypeItemIPGeoInZipField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_in_zip_field")
    autoload :SegmentTypeItemIPGeoInZipOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_in_zip_op")
    autoload :SegmentTypeItemIPGeoInZip, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_in_zip")
    autoload :SegmentTypeItemIPGeoUnknownField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_unknown_field")
    autoload :SegmentTypeItemIPGeoUnknownOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_unknown_op")
    autoload :SegmentTypeItemIPGeoUnknown, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_unknown")
    autoload :SegmentTypeItemIPGeoZipField, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_zip_field")
    autoload :SegmentTypeItemIPGeoZipOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_zip_op")
    autoload :SegmentTypeItemIPGeoZip, ::File.join(__dir__, "mailchimp/types/segment_type_item_ip_geo_zip")
    autoload :SegmentTypeItemSocialAgeField, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_age_field")
    autoload :SegmentTypeItemSocialAgeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_age_op")
    autoload :SegmentTypeItemSocialAgeValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_age_value")
    autoload :SegmentTypeItemSocialAge, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_age")
    autoload :SegmentTypeItemSocialGenderField, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_gender_field")
    autoload :SegmentTypeItemSocialGenderOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_gender_op")
    autoload :SegmentTypeItemSocialGenderValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_gender_value")
    autoload :SegmentTypeItemSocialGender, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_gender")
    autoload :SegmentTypeItemSocialInfluenceField, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_influence_field")
    autoload :SegmentTypeItemSocialInfluenceOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_influence_op")
    autoload :SegmentTypeItemSocialInfluence, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_influence")
    autoload :SegmentTypeItemSocialNetworkMemberField, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_member_field")
    autoload :SegmentTypeItemSocialNetworkMemberOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_member_op")
    autoload :SegmentTypeItemSocialNetworkMemberValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_member_value")
    autoload :SegmentTypeItemSocialNetworkMember, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_member")
    autoload :SegmentTypeItemSocialNetworkFollowField, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_follow_field")
    autoload :SegmentTypeItemSocialNetworkFollowOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_follow_op")
    autoload :SegmentTypeItemSocialNetworkFollowValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_follow_value")
    autoload :SegmentTypeItemSocialNetworkFollow, ::File.join(__dir__, "mailchimp/types/segment_type_item_social_network_follow")
    autoload :SegmentTypeItemAddressMergeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_address_merge_op")
    autoload :SegmentTypeItemAddressMerge, ::File.join(__dir__, "mailchimp/types/segment_type_item_address_merge")
    autoload :SegmentTypeItemZipMergeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_zip_merge_op")
    autoload :SegmentTypeItemZipMerge, ::File.join(__dir__, "mailchimp/types/segment_type_item_zip_merge")
    autoload :SegmentTypeItemBirthdayMergeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_birthday_merge_op")
    autoload :SegmentTypeItemBirthdayMerge, ::File.join(__dir__, "mailchimp/types/segment_type_item_birthday_merge")
    autoload :SegmentTypeItemDateMergeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_date_merge_op")
    autoload :SegmentTypeItemDateMerge, ::File.join(__dir__, "mailchimp/types/segment_type_item_date_merge")
    autoload :SegmentTypeItemSelectMergeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_select_merge_op")
    autoload :SegmentTypeItemSelectMerge, ::File.join(__dir__, "mailchimp/types/segment_type_item_select_merge")
    autoload :SegmentTypeItemTextMergeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_text_merge_op")
    autoload :SegmentTypeItemTextMerge, ::File.join(__dir__, "mailchimp/types/segment_type_item_text_merge")
    autoload :SegmentTypeItemEmailAddressField, ::File.join(__dir__, "mailchimp/types/segment_type_item_email_address_field")
    autoload :SegmentTypeItemEmailAddressOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_email_address_op")
    autoload :SegmentTypeItemEmailAddress, ::File.join(__dir__, "mailchimp/types/segment_type_item_email_address")
    autoload :SegmentTypeItemPredictedGenderField, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_gender_field")
    autoload :SegmentTypeItemPredictedGenderOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_gender_op")
    autoload :SegmentTypeItemPredictedGenderValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_gender_value")
    autoload :SegmentTypeItemPredictedGender, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_gender")
    autoload :SegmentTypeItemPredictedAgeField, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_age_field")
    autoload :SegmentTypeItemPredictedAgeOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_age_op")
    autoload :SegmentTypeItemPredictedAgeValue, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_age_value")
    autoload :SegmentTypeItemPredictedAge, ::File.join(__dir__, "mailchimp/types/segment_type_item_predicted_age")
    autoload :SegmentTypeItemNewSubscribersField, ::File.join(__dir__, "mailchimp/types/segment_type_item_new_subscribers_field")
    autoload :SegmentTypeItemNewSubscribersOp, ::File.join(__dir__, "mailchimp/types/segment_type_item_new_subscribers_op")
    autoload :SegmentTypeItemNewSubscribers, ::File.join(__dir__, "mailchimp/types/segment_type_item_new_subscribers")
    autoload :SegmentTypeItem, ::File.join(__dir__, "mailchimp/types/segment_type_item")
    autoload :SegmentType, ::File.join(__dir__, "mailchimp/types/segment_type")
    autoload :AutomationWorkflowLinksItemMethod, ::File.join(__dir__, "mailchimp/types/automation_workflow_links_item_method")
    autoload :AutomationWorkflowLinksItem, ::File.join(__dir__, "mailchimp/types/automation_workflow_links_item")
    autoload :AutomationWorkflowRecipients, ::File.join(__dir__, "mailchimp/types/automation_workflow_recipients")
    autoload :AutomationWorkflowReportSummary, ::File.join(__dir__, "mailchimp/types/automation_workflow_report_summary")
    autoload :AutomationWorkflowSettings, ::File.join(__dir__, "mailchimp/types/automation_workflow_settings")
    autoload :AutomationWorkflowStatus, ::File.join(__dir__, "mailchimp/types/automation_workflow_status")
    autoload :AutomationWorkflowTrackingCapsule, ::File.join(__dir__, "mailchimp/types/automation_workflow_tracking_capsule")
    autoload :AutomationWorkflowTrackingSalesforce, ::File.join(__dir__, "mailchimp/types/automation_workflow_tracking_salesforce")
    autoload :AutomationWorkflowTracking, ::File.join(__dir__, "mailchimp/types/automation_workflow_tracking")
    autoload :AutomationWorkflowTriggerSettingsRuntimeDaysItem, ::File.join(__dir__, "mailchimp/types/automation_workflow_trigger_settings_runtime_days_item")
    autoload :AutomationWorkflowTriggerSettingsRuntimeHoursType, ::File.join(__dir__, "mailchimp/types/automation_workflow_trigger_settings_runtime_hours_type")
    autoload :AutomationWorkflowTriggerSettingsRuntimeHours, ::File.join(__dir__, "mailchimp/types/automation_workflow_trigger_settings_runtime_hours")
    autoload :AutomationWorkflowTriggerSettingsRuntime, ::File.join(__dir__, "mailchimp/types/automation_workflow_trigger_settings_runtime")
    autoload :AutomationWorkflowTriggerSettingsWorkflowType, ::File.join(__dir__, "mailchimp/types/automation_workflow_trigger_settings_workflow_type")
    autoload :AutomationWorkflowTriggerSettings, ::File.join(__dir__, "mailchimp/types/automation_workflow_trigger_settings")
    autoload :AutomationWorkflow, ::File.join(__dir__, "mailchimp/types/automation_workflow")
    autoload :AutomationWorkflowEmailLinksItemMethod, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_links_item_method")
    autoload :AutomationWorkflowEmailLinksItem, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_links_item")
    autoload :AutomationWorkflowEmailDelayAction, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_delay_action")
    autoload :AutomationWorkflowEmailDelayDirection, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_delay_direction")
    autoload :AutomationWorkflowEmailDelayType, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_delay_type")
    autoload :AutomationWorkflowEmailDelay, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_delay")
    autoload :AutomationWorkflowEmailRecipientsSegmentOptsMatch, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_recipients_segment_opts_match")
    autoload :AutomationWorkflowEmailRecipientsSegmentOptsSavedSegmentID, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_recipients_segment_opts_saved_segment_id")
    autoload :AutomationWorkflowEmailRecipientsSegmentOpts, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_recipients_segment_opts")
    autoload :AutomationWorkflowEmailRecipients, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_recipients")
    autoload :AutomationWorkflowEmailReportSummary, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_report_summary")
    autoload :AutomationWorkflowEmailSettings, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_settings")
    autoload :AutomationWorkflowEmailSocialCard, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_social_card")
    autoload :AutomationWorkflowEmailStatus, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_status")
    autoload :AutomationWorkflowEmailTrackingCapsule, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_tracking_capsule")
    autoload :AutomationWorkflowEmailTrackingSalesforce, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_tracking_salesforce")
    autoload :AutomationWorkflowEmailTracking, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_tracking")
    autoload :AutomationWorkflowEmailTriggerSettingsRuntimeDaysItem, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_trigger_settings_runtime_days_item")
    autoload :AutomationWorkflowEmailTriggerSettingsRuntimeHoursType, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_trigger_settings_runtime_hours_type")
    autoload :AutomationWorkflowEmailTriggerSettingsRuntimeHours, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_trigger_settings_runtime_hours")
    autoload :AutomationWorkflowEmailTriggerSettingsRuntime, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_trigger_settings_runtime")
    autoload :AutomationWorkflowEmailTriggerSettingsWorkflowType, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_trigger_settings_workflow_type")
    autoload :AutomationWorkflowEmailTriggerSettings, ::File.join(__dir__, "mailchimp/types/automation_workflow_email_trigger_settings")
    autoload :AutomationWorkflowEmail, ::File.join(__dir__, "mailchimp/types/automation_workflow_email")
    autoload :SubscriberRemovedFromAutomationWorkflowLinksItemItemMethod, ::File.join(__dir__, "mailchimp/types/subscriber_removed_from_automation_workflow_links_item_item_method")
    autoload :SubscriberRemovedFromAutomationWorkflowLinksItemItem, ::File.join(__dir__, "mailchimp/types/subscriber_removed_from_automation_workflow_links_item_item")
    autoload :SubscriberRemovedFromAutomationWorkflow, ::File.join(__dir__, "mailchimp/types/subscriber_removed_from_automation_workflow")
    autoload :BatchWebhookLinksItemItemMethod, ::File.join(__dir__, "mailchimp/types/batch_webhook_links_item_item_method")
    autoload :BatchWebhookLinksItemItem, ::File.join(__dir__, "mailchimp/types/batch_webhook_links_item_item")
    autoload :BatchWebhook, ::File.join(__dir__, "mailchimp/types/batch_webhook")
    autoload :BatchLinksItemMethod, ::File.join(__dir__, "mailchimp/types/batch_links_item_method")
    autoload :BatchLinksItem, ::File.join(__dir__, "mailchimp/types/batch_links_item")
    autoload :BatchCompletedAtOne, ::File.join(__dir__, "mailchimp/types/batch_completed_at_one")
    autoload :BatchCompletedAt, ::File.join(__dir__, "mailchimp/types/batch_completed_at")
    autoload :BatchStatus, ::File.join(__dir__, "mailchimp/types/batch_status")
    autoload :Batch, ::File.join(__dir__, "mailchimp/types/batch")
    autoload :CampaignsLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaigns_links_item_method")
    autoload :CampaignsLinksItem, ::File.join(__dir__, "mailchimp/types/campaigns_links_item")
    autoload :CampaignsContentType, ::File.join(__dir__, "mailchimp/types/campaigns_content_type")
    autoload :CampaignsDeliveryStatusStatus, ::File.join(__dir__, "mailchimp/types/campaigns_delivery_status_status")
    autoload :CampaignsDeliveryStatus, ::File.join(__dir__, "mailchimp/types/campaigns_delivery_status")
    autoload :CampaignsRecipientsSegmentOptsMatch, ::File.join(__dir__, "mailchimp/types/campaigns_recipients_segment_opts_match")
    autoload :CampaignsRecipientsSegmentOptsSavedSegmentID, ::File.join(__dir__, "mailchimp/types/campaigns_recipients_segment_opts_saved_segment_id")
    autoload :CampaignsRecipientsSegmentOpts, ::File.join(__dir__, "mailchimp/types/campaigns_recipients_segment_opts")
    autoload :CampaignsRecipientsSegmentsExcludedItem, ::File.join(__dir__, "mailchimp/types/campaigns_recipients_segments_excluded_item")
    autoload :CampaignsRecipientsSegmentsTargetsItem, ::File.join(__dir__, "mailchimp/types/campaigns_recipients_segments_targets_item")
    autoload :CampaignsRecipientsSegments, ::File.join(__dir__, "mailchimp/types/campaigns_recipients_segments")
    autoload :CampaignsRecipients, ::File.join(__dir__, "mailchimp/types/campaigns_recipients")
    autoload :CampaignsReportSummaryEcommerce, ::File.join(__dir__, "mailchimp/types/campaigns_report_summary_ecommerce")
    autoload :CampaignsReportSummary, ::File.join(__dir__, "mailchimp/types/campaigns_report_summary")
    autoload :CampaignsResendShortcutEligibilityToNewSubscribers, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_eligibility_to_new_subscribers")
    autoload :CampaignsResendShortcutEligibilityToNonClickers, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_eligibility_to_non_clickers")
    autoload :CampaignsResendShortcutEligibilityToNonOpeners, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_eligibility_to_non_openers")
    autoload :CampaignsResendShortcutEligibilityToNonPurchasers, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_eligibility_to_non_purchasers")
    autoload :CampaignsResendShortcutEligibility, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_eligibility")
    autoload :CampaignsResendShortcutUsageOriginalCampaignShortcutType, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_usage_original_campaign_shortcut_type")
    autoload :CampaignsResendShortcutUsageOriginalCampaign, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_usage_original_campaign")
    autoload :CampaignsResendShortcutUsageShortcutCampaignsItemShortcutType, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_usage_shortcut_campaigns_item_shortcut_type")
    autoload :CampaignsResendShortcutUsageShortcutCampaignsItemStatus, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_usage_shortcut_campaigns_item_status")
    autoload :CampaignsResendShortcutUsageShortcutCampaignsItem, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_usage_shortcut_campaigns_item")
    autoload :CampaignsResendShortcutUsage, ::File.join(__dir__, "mailchimp/types/campaigns_resend_shortcut_usage")
    autoload :CampaignsRssOptsFrequency, ::File.join(__dir__, "mailchimp/types/campaigns_rss_opts_frequency")
    autoload :CampaignsRssOptsScheduleDailySend, ::File.join(__dir__, "mailchimp/types/campaigns_rss_opts_schedule_daily_send")
    autoload :CampaignsRssOptsScheduleWeeklySendDay, ::File.join(__dir__, "mailchimp/types/campaigns_rss_opts_schedule_weekly_send_day")
    autoload :CampaignsRssOptsSchedule, ::File.join(__dir__, "mailchimp/types/campaigns_rss_opts_schedule")
    autoload :CampaignsRssOpts, ::File.join(__dir__, "mailchimp/types/campaigns_rss_opts")
    autoload :CampaignsSettings, ::File.join(__dir__, "mailchimp/types/campaigns_settings")
    autoload :CampaignsSocialCard, ::File.join(__dir__, "mailchimp/types/campaigns_social_card")
    autoload :CampaignsStatus, ::File.join(__dir__, "mailchimp/types/campaigns_status")
    autoload :CampaignsType, ::File.join(__dir__, "mailchimp/types/campaigns_type")
    autoload :CampaignsVariateSettingsCombinationsItem, ::File.join(__dir__, "mailchimp/types/campaigns_variate_settings_combinations_item")
    autoload :CampaignsVariateSettingsWinnerCriteria, ::File.join(__dir__, "mailchimp/types/campaigns_variate_settings_winner_criteria")
    autoload :CampaignsVariateSettings, ::File.join(__dir__, "mailchimp/types/campaigns_variate_settings")
    autoload :CampaignTrackingOptionsCapsule, ::File.join(__dir__, "mailchimp/types/campaign_tracking_options_capsule")
    autoload :CampaignTrackingOptionsSalesforce, ::File.join(__dir__, "mailchimp/types/campaign_tracking_options_salesforce")
    autoload :CampaignTrackingOptions, ::File.join(__dir__, "mailchimp/types/campaign_tracking_options")
    autoload :AbTestingOptionsPickWinner, ::File.join(__dir__, "mailchimp/types/ab_testing_options_pick_winner")
    autoload :AbTestingOptionsSplitTest, ::File.join(__dir__, "mailchimp/types/ab_testing_options_split_test")
    autoload :AbTestingOptionsWaitUnits, ::File.join(__dir__, "mailchimp/types/ab_testing_options_wait_units")
    autoload :AbTestingOptions, ::File.join(__dir__, "mailchimp/types/ab_testing_options")
    autoload :Campaigns, ::File.join(__dir__, "mailchimp/types/campaigns")
    autoload :ConnectedSiteLinksItemMethod, ::File.join(__dir__, "mailchimp/types/connected_site_links_item_method")
    autoload :ConnectedSiteLinksItem, ::File.join(__dir__, "mailchimp/types/connected_site_links_item")
    autoload :ConnectedSiteSiteScript, ::File.join(__dir__, "mailchimp/types/connected_site_site_script")
    autoload :ConnectedSite, ::File.join(__dir__, "mailchimp/types/connected_site")
    autoload :ConversationLinksItemMethod, ::File.join(__dir__, "mailchimp/types/conversation_links_item_method")
    autoload :ConversationLinksItem, ::File.join(__dir__, "mailchimp/types/conversation_links_item")
    autoload :ConversationLastMessage, ::File.join(__dir__, "mailchimp/types/conversation_last_message")
    autoload :Conversation, ::File.join(__dir__, "mailchimp/types/conversation")
    autoload :ConversationMessageLinksItemMethod, ::File.join(__dir__, "mailchimp/types/conversation_message_links_item_method")
    autoload :ConversationMessageLinksItem, ::File.join(__dir__, "mailchimp/types/conversation_message_links_item")
    autoload :ConversationMessage, ::File.join(__dir__, "mailchimp/types/conversation_message")
    autoload :ECommerceOrderLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_order_links_item_method")
    autoload :ECommerceOrderLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_order_links_item")
    autoload :ECommerceOrderBillingAddress, ::File.join(__dir__, "mailchimp/types/e_commerce_order_billing_address")
    autoload :ECommerceOrderOrderTotal, ::File.join(__dir__, "mailchimp/types/e_commerce_order_order_total")
    autoload :ECommerceOrderOutreach, ::File.join(__dir__, "mailchimp/types/e_commerce_order_outreach")
    autoload :ECommerceOrderPromosItemType, ::File.join(__dir__, "mailchimp/types/e_commerce_order_promos_item_type")
    autoload :ECommerceOrderPromosItem, ::File.join(__dir__, "mailchimp/types/e_commerce_order_promos_item")
    autoload :ECommerceOrderShippingAddress, ::File.join(__dir__, "mailchimp/types/e_commerce_order_shipping_address")
    autoload :ECommerceOrderShippingTotal, ::File.join(__dir__, "mailchimp/types/e_commerce_order_shipping_total")
    autoload :ECommerceOrderTaxTotal, ::File.join(__dir__, "mailchimp/types/e_commerce_order_tax_total")
    autoload :ECommerceOrderTrackingCode, ::File.join(__dir__, "mailchimp/types/e_commerce_order_tracking_code")
    autoload :ECommerceCustomerLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_customer_links_item_method")
    autoload :ECommerceCustomerLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_customer_links_item")
    autoload :ECommerceCustomerAddress, ::File.join(__dir__, "mailchimp/types/e_commerce_customer_address")
    autoload :ECommerceCustomerTotalSpent, ::File.join(__dir__, "mailchimp/types/e_commerce_customer_total_spent")
    autoload :ECommerceCustomer, ::File.join(__dir__, "mailchimp/types/e_commerce_customer")
    autoload :ECommerceOrderLineItemLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_order_line_item_links_item_method")
    autoload :ECommerceOrderLineItemLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_order_line_item_links_item")
    autoload :ECommerceOrderLineItemPrice, ::File.join(__dir__, "mailchimp/types/e_commerce_order_line_item_price")
    autoload :ECommerceOrderLineItem, ::File.join(__dir__, "mailchimp/types/e_commerce_order_line_item")
    autoload :ECommerceOrder, ::File.join(__dir__, "mailchimp/types/e_commerce_order")
    autoload :ECommerceStoreLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_store_links_item_method")
    autoload :ECommerceStoreLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_store_links_item")
    autoload :ECommerceStoreAddress, ::File.join(__dir__, "mailchimp/types/e_commerce_store_address")
    autoload :ECommerceStoreAutomationsAbandonedBrowseStatus, ::File.join(__dir__, "mailchimp/types/e_commerce_store_automations_abandoned_browse_status")
    autoload :ECommerceStoreAutomationsAbandonedBrowse, ::File.join(__dir__, "mailchimp/types/e_commerce_store_automations_abandoned_browse")
    autoload :ECommerceStoreAutomationsAbandonedCartStatus, ::File.join(__dir__, "mailchimp/types/e_commerce_store_automations_abandoned_cart_status")
    autoload :ECommerceStoreAutomationsAbandonedCart, ::File.join(__dir__, "mailchimp/types/e_commerce_store_automations_abandoned_cart")
    autoload :ECommerceStoreAutomations, ::File.join(__dir__, "mailchimp/types/e_commerce_store_automations")
    autoload :ECommerceStoreConnectedSiteSiteScript, ::File.join(__dir__, "mailchimp/types/e_commerce_store_connected_site_site_script")
    autoload :ECommerceStoreConnectedSite, ::File.join(__dir__, "mailchimp/types/e_commerce_store_connected_site")
    autoload :ECommerceStore, ::File.join(__dir__, "mailchimp/types/e_commerce_store")
    autoload :ECommerceCartLineItemLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_cart_line_item_links_item_method")
    autoload :ECommerceCartLineItemLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_cart_line_item_links_item")
    autoload :ECommerceCartLineItem, ::File.join(__dir__, "mailchimp/types/e_commerce_cart_line_item")
    autoload :ECommerceCartLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_cart_links_item_method")
    autoload :ECommerceCartLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_cart_links_item")
    autoload :ECommerceCart, ::File.join(__dir__, "mailchimp/types/e_commerce_cart")
    autoload :EcommerceStoresOrdersPostID, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post_id")
    autoload :EcommerceStoresOrdersPostImagesItemVariantIDsItem, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post_images_item_variant_ids_item")
    autoload :EcommerceStoresOrdersPostImagesItem, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post_images_item")
    autoload :EcommerceStoresOrdersPostVariantsItemID, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post_variants_item_id")
    autoload :EcommerceStoresOrdersPostVariantsItemPrice, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post_variants_item_price")
    autoload :EcommerceStoresOrdersPostVariantsItem, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post_variants_item")
    autoload :EcommerceStoresOrdersPost, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_orders_post")
    autoload :ECommerceProductLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_product_links_item_method")
    autoload :ECommerceProductLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_product_links_item")
    autoload :ECommerceProductImagesItemLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_product_images_item_links_item_method")
    autoload :ECommerceProductImagesItemLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_product_images_item_links_item")
    autoload :ECommerceProductImagesItem, ::File.join(__dir__, "mailchimp/types/e_commerce_product_images_item")
    autoload :ECommerceProductVariantLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_product_variant_links_item_method")
    autoload :ECommerceProductVariantLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_product_variant_links_item")
    autoload :ECommerceProductVariant, ::File.join(__dir__, "mailchimp/types/e_commerce_product_variant")
    autoload :ECommerceProduct, ::File.join(__dir__, "mailchimp/types/e_commerce_product")
    autoload :ECommercePromoRuleLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_rule_links_item_method")
    autoload :ECommercePromoRuleLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_rule_links_item")
    autoload :ECommercePromoRuleTarget, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_rule_target")
    autoload :ECommercePromoRuleType, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_rule_type")
    autoload :ECommercePromoRule, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_rule")
    autoload :ECommercePromoCodeLinksItemMethod, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_code_links_item_method")
    autoload :ECommercePromoCodeLinksItem, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_code_links_item")
    autoload :ECommercePromoCode, ::File.join(__dir__, "mailchimp/types/e_commerce_promo_code")
    autoload :FacebookAdRecipientsSegmentOptsMatch, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients_segment_opts_match")
    autoload :FacebookAdRecipientsSegmentOptsSavedSegmentID, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients_segment_opts_saved_segment_id")
    autoload :FacebookAdRecipientsSegmentOpts, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients_segment_opts")
    autoload :FacebookAdRecipientsSegmentsExcludedItem, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients_segments_excluded_item")
    autoload :FacebookAdRecipientsSegmentsTargetsItem, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients_segments_targets_item")
    autoload :FacebookAdRecipientsSegments, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients_segments")
    autoload :FacebookAdRecipients, ::File.join(__dir__, "mailchimp/types/facebook_ad_recipients")
    autoload :FacebookAdReportSummaryEcommerce, ::File.join(__dir__, "mailchimp/types/facebook_ad_report_summary_ecommerce")
    autoload :FacebookAdReportSummary, ::File.join(__dir__, "mailchimp/types/facebook_ad_report_summary")
    autoload :FacebookAdStatus, ::File.join(__dir__, "mailchimp/types/facebook_ad_status")
    autoload :FacebookAdType, ::File.join(__dir__, "mailchimp/types/facebook_ad_type")
    autoload :FacebookAd, ::File.join(__dir__, "mailchimp/types/facebook_ad")
    autoload :FacebookAdsAudienceEmailSource, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience_email_source")
    autoload :FacebookAdsAudienceSourceType, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience_source_type")
    autoload :FacebookAdsAudienceTargetingSpecsInterestsItem, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience_targeting_specs_interests_item")
    autoload :FacebookAdsAudienceTargetingSpecsLocations, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience_targeting_specs_locations")
    autoload :FacebookAdsAudienceTargetingSpecs, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience_targeting_specs")
    autoload :FacebookAdsAudienceType, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience_type")
    autoload :FacebookAdsAudience, ::File.join(__dir__, "mailchimp/types/facebook_ads_audience")
    autoload :FacebookAdsBudget, ::File.join(__dir__, "mailchimp/types/facebook_ads_budget")
    autoload :FacebookAdsChannel, ::File.join(__dir__, "mailchimp/types/facebook_ads_channel")
    autoload :FacebookAdsContentAttachmentsItem, ::File.join(__dir__, "mailchimp/types/facebook_ads_content_attachments_item")
    autoload :FacebookAdsContent, ::File.join(__dir__, "mailchimp/types/facebook_ads_content")
    autoload :FacebookAdsFeedback, ::File.join(__dir__, "mailchimp/types/facebook_ads_feedback")
    autoload :FacebookAdsSite, ::File.join(__dir__, "mailchimp/types/facebook_ads_site")
    autoload :FacebookAdsLinksItemMethod, ::File.join(__dir__, "mailchimp/types/facebook_ads_links_item_method")
    autoload :FacebookAdsLinksItem, ::File.join(__dir__, "mailchimp/types/facebook_ads_links_item")
    autoload :FacebookAds, ::File.join(__dir__, "mailchimp/types/facebook_ads")
    autoload :GalleryFileLinksItemMethod, ::File.join(__dir__, "mailchimp/types/gallery_file_links_item_method")
    autoload :GalleryFileLinksItem, ::File.join(__dir__, "mailchimp/types/gallery_file_links_item")
    autoload :GalleryFileType, ::File.join(__dir__, "mailchimp/types/gallery_file_type")
    autoload :GalleryFile, ::File.join(__dir__, "mailchimp/types/gallery_file")
    autoload :LandingPageLinksItemMethod, ::File.join(__dir__, "mailchimp/types/landing_page_links_item_method")
    autoload :LandingPageLinksItem, ::File.join(__dir__, "mailchimp/types/landing_page_links_item")
    autoload :LandingPageStatus, ::File.join(__dir__, "mailchimp/types/landing_page_status")
    autoload :LandingPageTracking, ::File.join(__dir__, "mailchimp/types/landing_page_tracking")
    autoload :LandingPage, ::File.join(__dir__, "mailchimp/types/landing_page")
    autoload :SubscriberListLinksItemMethod, ::File.join(__dir__, "mailchimp/types/subscriber_list_links_item_method")
    autoload :SubscriberListLinksItem, ::File.join(__dir__, "mailchimp/types/subscriber_list_links_item")
    autoload :SubscriberListCampaignDefaults, ::File.join(__dir__, "mailchimp/types/subscriber_list_campaign_defaults")
    autoload :SubscriberListContact, ::File.join(__dir__, "mailchimp/types/subscriber_list_contact")
    autoload :SubscriberListStats, ::File.join(__dir__, "mailchimp/types/subscriber_list_stats")
    autoload :SubscriberListVisibility, ::File.join(__dir__, "mailchimp/types/subscriber_list_visibility")
    autoload :SubscriberList, ::File.join(__dir__, "mailchimp/types/subscriber_list")
    autoload :ListsPostLinksItemMethod, ::File.join(__dir__, "mailchimp/types/lists_post_links_item_method")
    autoload :ListsPostLinksItem, ::File.join(__dir__, "mailchimp/types/lists_post_links_item")
    autoload :ListsPostLastNote, ::File.join(__dir__, "mailchimp/types/lists_post_last_note")
    autoload :ListsPostLocation, ::File.join(__dir__, "mailchimp/types/lists_post_location")
    autoload :ListsPostStats, ::File.join(__dir__, "mailchimp/types/lists_post_stats")
    autoload :ListsPostStatus, ::File.join(__dir__, "mailchimp/types/lists_post_status")
    autoload :ListsPostTagsItem, ::File.join(__dir__, "mailchimp/types/lists_post_tags_item")
    autoload :ListsPost, ::File.join(__dir__, "mailchimp/types/lists_post")
    autoload :ListsAbuseReportsLinksItemMethod, ::File.join(__dir__, "mailchimp/types/lists_abuse_reports_links_item_method")
    autoload :ListsAbuseReportsLinksItem, ::File.join(__dir__, "mailchimp/types/lists_abuse_reports_links_item")
    autoload :ListsAbuseReportsMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/lists_abuse_reports_merge_fields_value_addr1")
    autoload :ListsAbuseReportsMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/lists_abuse_reports_merge_fields_value")
    autoload :ListsAbuseReports, ::File.join(__dir__, "mailchimp/types/lists_abuse_reports")
    autoload :GrowthHistoryLinksItemMethod, ::File.join(__dir__, "mailchimp/types/growth_history_links_item_method")
    autoload :GrowthHistoryLinksItem, ::File.join(__dir__, "mailchimp/types/growth_history_links_item")
    autoload :GrowthHistory, ::File.join(__dir__, "mailchimp/types/growth_history")
    autoload :InterestCategoryLinksItemMethod, ::File.join(__dir__, "mailchimp/types/interest_category_links_item_method")
    autoload :InterestCategoryLinksItem, ::File.join(__dir__, "mailchimp/types/interest_category_links_item")
    autoload :InterestCategoryType, ::File.join(__dir__, "mailchimp/types/interest_category_type")
    autoload :InterestCategory, ::File.join(__dir__, "mailchimp/types/interest_category")
    autoload :InterestLinksItemMethod, ::File.join(__dir__, "mailchimp/types/interest_links_item_method")
    autoload :InterestLinksItem, ::File.join(__dir__, "mailchimp/types/interest_links_item")
    autoload :Interest, ::File.join(__dir__, "mailchimp/types/interest")
    autoload :ListMembersLinksItemMethod, ::File.join(__dir__, "mailchimp/types/list_members_links_item_method")
    autoload :ListMembersLinksItem, ::File.join(__dir__, "mailchimp/types/list_members_links_item")
    autoload :ListMembersLastNote, ::File.join(__dir__, "mailchimp/types/list_members_last_note")
    autoload :ListMembersLocation, ::File.join(__dir__, "mailchimp/types/list_members_location")
    autoload :ListMembersMarketingPermissionsItem, ::File.join(__dir__, "mailchimp/types/list_members_marketing_permissions_item")
    autoload :ListMembersMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/list_members_merge_fields_value_addr1")
    autoload :ListMembersMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/list_members_merge_fields_value")
    autoload :ListMembersSmsSubscriptionStatus, ::File.join(__dir__, "mailchimp/types/list_members_sms_subscription_status")
    autoload :ListMembersStatsEcommerceData, ::File.join(__dir__, "mailchimp/types/list_members_stats_ecommerce_data")
    autoload :ListMembersStats, ::File.join(__dir__, "mailchimp/types/list_members_stats")
    autoload :ListMembersStatus, ::File.join(__dir__, "mailchimp/types/list_members_status")
    autoload :ListMembersTagsItem, ::File.join(__dir__, "mailchimp/types/list_members_tags_item")
    autoload :ListMembers, ::File.join(__dir__, "mailchimp/types/list_members")
    autoload :MemberNotesLinksItemMethod, ::File.join(__dir__, "mailchimp/types/member_notes_links_item_method")
    autoload :MemberNotesLinksItem, ::File.join(__dir__, "mailchimp/types/member_notes_links_item")
    autoload :MemberNotes, ::File.join(__dir__, "mailchimp/types/member_notes")
    autoload :MergeFieldLinksItemMethod, ::File.join(__dir__, "mailchimp/types/merge_field_links_item_method")
    autoload :MergeFieldLinksItem, ::File.join(__dir__, "mailchimp/types/merge_field_links_item")
    autoload :MergeFieldOptions, ::File.join(__dir__, "mailchimp/types/merge_field_options")
    autoload :MergeFieldType, ::File.join(__dir__, "mailchimp/types/merge_field_type")
    autoload :MergeField, ::File.join(__dir__, "mailchimp/types/merge_field")
    autoload :ListLinksItemMethod, ::File.join(__dir__, "mailchimp/types/list_links_item_method")
    autoload :ListLinksItem, ::File.join(__dir__, "mailchimp/types/list_links_item")
    autoload :ListOptionsMatch, ::File.join(__dir__, "mailchimp/types/list_options_match")
    autoload :ListOptions, ::File.join(__dir__, "mailchimp/types/list_options")
    autoload :ListType, ::File.join(__dir__, "mailchimp/types/list_type")
    autoload :List, ::File.join(__dir__, "mailchimp/types/list")
    autoload :ListsSegmentsMembersLinksItemMethod, ::File.join(__dir__, "mailchimp/types/lists_segments_members_links_item_method")
    autoload :ListsSegmentsMembersLinksItem, ::File.join(__dir__, "mailchimp/types/lists_segments_members_links_item")
    autoload :ListsSegmentsMembersLastNote, ::File.join(__dir__, "mailchimp/types/lists_segments_members_last_note")
    autoload :ListsSegmentsMembersLocation, ::File.join(__dir__, "mailchimp/types/lists_segments_members_location")
    autoload :ListsSegmentsMembersMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/lists_segments_members_merge_fields_value_addr1")
    autoload :ListsSegmentsMembersMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/lists_segments_members_merge_fields_value")
    autoload :ListsSegmentsMembersStats, ::File.join(__dir__, "mailchimp/types/lists_segments_members_stats")
    autoload :ListsSegmentsMembersStatus, ::File.join(__dir__, "mailchimp/types/lists_segments_members_status")
    autoload :ListsSegmentsMembers, ::File.join(__dir__, "mailchimp/types/lists_segments_members")
    autoload :SignupFormLinksItemMethod, ::File.join(__dir__, "mailchimp/types/signup_form_links_item_method")
    autoload :SignupFormLinksItem, ::File.join(__dir__, "mailchimp/types/signup_form_links_item")
    autoload :SignupFormContentsItemSection, ::File.join(__dir__, "mailchimp/types/signup_form_contents_item_section")
    autoload :SignupFormContentsItem, ::File.join(__dir__, "mailchimp/types/signup_form_contents_item")
    autoload :SignupFormHeaderImageAlign, ::File.join(__dir__, "mailchimp/types/signup_form_header_image_align")
    autoload :SignupFormHeaderImageBorderStyle, ::File.join(__dir__, "mailchimp/types/signup_form_header_image_border_style")
    autoload :SignupFormHeaderImageTarget, ::File.join(__dir__, "mailchimp/types/signup_form_header_image_target")
    autoload :SignupFormHeader, ::File.join(__dir__, "mailchimp/types/signup_form_header")
    autoload :SignupFormStylesItemOptionsItem, ::File.join(__dir__, "mailchimp/types/signup_form_styles_item_options_item")
    autoload :SignupFormStylesItemSelector, ::File.join(__dir__, "mailchimp/types/signup_form_styles_item_selector")
    autoload :SignupFormStylesItem, ::File.join(__dir__, "mailchimp/types/signup_form_styles_item")
    autoload :SignupForm, ::File.join(__dir__, "mailchimp/types/signup_form")
    autoload :ListWebhooksLinksItemMethod, ::File.join(__dir__, "mailchimp/types/list_webhooks_links_item_method")
    autoload :ListWebhooksLinksItem, ::File.join(__dir__, "mailchimp/types/list_webhooks_links_item")
    autoload :ListWebhooksEvents, ::File.join(__dir__, "mailchimp/types/list_webhooks_events")
    autoload :ListWebhooksSources, ::File.join(__dir__, "mailchimp/types/list_webhooks_sources")
    autoload :ListWebhooks, ::File.join(__dir__, "mailchimp/types/list_webhooks")
    autoload :ReportingFacebookAdAudienceEmailSource, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_email_source")
    autoload :ReportingFacebookAdAudienceSourceType, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_source_type")
    autoload :ReportingFacebookAdAudienceTargetingSpecsInterestsItem, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_targeting_specs_interests_item")
    autoload :ReportingFacebookAdAudienceTargetingSpecsLocations, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_targeting_specs_locations")
    autoload :ReportingFacebookAdAudienceTargetingSpecs, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_targeting_specs")
    autoload :ReportingFacebookAdAudienceType, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_type")
    autoload :ReportingFacebookAdAudience, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience")
    autoload :ReportingFacebookAdAudienceActivityClicksItem, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_activity_clicks_item")
    autoload :ReportingFacebookAdAudienceActivityImpressionsItem, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_activity_impressions_item")
    autoload :ReportingFacebookAdAudienceActivityRevenueItem, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_activity_revenue_item")
    autoload :ReportingFacebookAdAudienceActivity, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_audience_activity")
    autoload :ReportingFacebookAdBudget, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_budget")
    autoload :ReportingFacebookAdChannel, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_channel")
    autoload :ReportingFacebookAdReportSummaryAverageDailyBudget, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_report_summary_average_daily_budget")
    autoload :ReportingFacebookAdReportSummaryAverageOrderAmount, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_report_summary_average_order_amount")
    autoload :ReportingFacebookAdReportSummaryCostPerClick, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_report_summary_cost_per_click")
    autoload :ReportingFacebookAdReportSummaryEcommerce, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_report_summary_ecommerce")
    autoload :ReportingFacebookAdReportSummaryExtendedAt, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_report_summary_extended_at")
    autoload :ReportingFacebookAdReportSummary, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_report_summary")
    autoload :ReportingFacebookAdLinksItemMethod, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_links_item_method")
    autoload :ReportingFacebookAdLinksItem, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad_links_item")
    autoload :ReportingFacebookAd, ::File.join(__dir__, "mailchimp/types/reporting_facebook_ad")
    autoload :LandingPageReportLinksItemMethod, ::File.join(__dir__, "mailchimp/types/landing_page_report_links_item_method")
    autoload :LandingPageReportLinksItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_links_item")
    autoload :LandingPageReportEcommerce, ::File.join(__dir__, "mailchimp/types/landing_page_report_ecommerce")
    autoload :LandingPageReportSignupTagsItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_signup_tags_item")
    autoload :LandingPageReportTimeseriesDailyStatsClicksItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_daily_stats_clicks_item")
    autoload :LandingPageReportTimeseriesDailyStatsUniqueVisitsItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_daily_stats_unique_visits_item")
    autoload :LandingPageReportTimeseriesDailyStatsVisitsItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_daily_stats_visits_item")
    autoload :LandingPageReportTimeseriesDailyStats, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_daily_stats")
    autoload :LandingPageReportTimeseriesWeeklyStatsClicksItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_weekly_stats_clicks_item")
    autoload :LandingPageReportTimeseriesWeeklyStatsUniqueVisitsItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_weekly_stats_unique_visits_item")
    autoload :LandingPageReportTimeseriesWeeklyStatsVisitsItem, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_weekly_stats_visits_item")
    autoload :LandingPageReportTimeseriesWeeklyStats, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries_weekly_stats")
    autoload :LandingPageReportTimeseries, ::File.join(__dir__, "mailchimp/types/landing_page_report_timeseries")
    autoload :LandingPageReport, ::File.join(__dir__, "mailchimp/types/landing_page_report")
    autoload :SurveyQuestionReportContactCounts, ::File.join(__dir__, "mailchimp/types/survey_question_report_contact_counts")
    autoload :SurveyQuestionReportMergeFieldType, ::File.join(__dir__, "mailchimp/types/survey_question_report_merge_field_type")
    autoload :SurveyQuestionReportMergeField, ::File.join(__dir__, "mailchimp/types/survey_question_report_merge_field")
    autoload :SurveyQuestionReportOptionsItem, ::File.join(__dir__, "mailchimp/types/survey_question_report_options_item")
    autoload :SurveyQuestionReportType, ::File.join(__dir__, "mailchimp/types/survey_question_report_type")
    autoload :SurveyQuestionReport, ::File.join(__dir__, "mailchimp/types/survey_question_report")
    autoload :CampaignReportLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaign_report_links_item_method")
    autoload :CampaignReportLinksItem, ::File.join(__dir__, "mailchimp/types/campaign_report_links_item")
    autoload :CampaignReportAbSplitA, ::File.join(__dir__, "mailchimp/types/campaign_report_ab_split_a")
    autoload :CampaignReportAbSplitB, ::File.join(__dir__, "mailchimp/types/campaign_report_ab_split_b")
    autoload :CampaignReportAbSplit, ::File.join(__dir__, "mailchimp/types/campaign_report_ab_split")
    autoload :CampaignReportBounces, ::File.join(__dir__, "mailchimp/types/campaign_report_bounces")
    autoload :CampaignReportClicks, ::File.join(__dir__, "mailchimp/types/campaign_report_clicks")
    autoload :CampaignReportDeliveryStatusStatus, ::File.join(__dir__, "mailchimp/types/campaign_report_delivery_status_status")
    autoload :CampaignReportDeliveryStatus, ::File.join(__dir__, "mailchimp/types/campaign_report_delivery_status")
    autoload :CampaignReportEcommerce, ::File.join(__dir__, "mailchimp/types/campaign_report_ecommerce")
    autoload :CampaignReportFacebookLikes, ::File.join(__dir__, "mailchimp/types/campaign_report_facebook_likes")
    autoload :CampaignReportForwards, ::File.join(__dir__, "mailchimp/types/campaign_report_forwards")
    autoload :CampaignReportIndustryStats, ::File.join(__dir__, "mailchimp/types/campaign_report_industry_stats")
    autoload :CampaignReportListStats, ::File.join(__dir__, "mailchimp/types/campaign_report_list_stats")
    autoload :CampaignReportOpens, ::File.join(__dir__, "mailchimp/types/campaign_report_opens")
    autoload :CampaignReportShareReport, ::File.join(__dir__, "mailchimp/types/campaign_report_share_report")
    autoload :CampaignReportTimeseriesItem, ::File.join(__dir__, "mailchimp/types/campaign_report_timeseries_item")
    autoload :CampaignReportTimewarpItem, ::File.join(__dir__, "mailchimp/types/campaign_report_timewarp_item")
    autoload :CampaignReport, ::File.join(__dir__, "mailchimp/types/campaign_report")
    autoload :AbuseComplaintLinksItemMethod, ::File.join(__dir__, "mailchimp/types/abuse_complaint_links_item_method")
    autoload :AbuseComplaintLinksItem, ::File.join(__dir__, "mailchimp/types/abuse_complaint_links_item")
    autoload :AbuseComplaintMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/abuse_complaint_merge_fields_value_addr1")
    autoload :AbuseComplaintMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/abuse_complaint_merge_fields_value")
    autoload :AbuseComplaint, ::File.join(__dir__, "mailchimp/types/abuse_complaint")
    autoload :ClickDetailReportLinksItemMethod, ::File.join(__dir__, "mailchimp/types/click_detail_report_links_item_method")
    autoload :ClickDetailReportLinksItem, ::File.join(__dir__, "mailchimp/types/click_detail_report_links_item")
    autoload :ClickDetailReportAbSplitA, ::File.join(__dir__, "mailchimp/types/click_detail_report_ab_split_a")
    autoload :ClickDetailReportAbSplitB, ::File.join(__dir__, "mailchimp/types/click_detail_report_ab_split_b")
    autoload :ClickDetailReportAbSplit, ::File.join(__dir__, "mailchimp/types/click_detail_report_ab_split")
    autoload :ClickDetailReport, ::File.join(__dir__, "mailchimp/types/click_detail_report")
    autoload :ClickDetailMemberLinksItemMethod, ::File.join(__dir__, "mailchimp/types/click_detail_member_links_item_method")
    autoload :ClickDetailMemberLinksItem, ::File.join(__dir__, "mailchimp/types/click_detail_member_links_item")
    autoload :ClickDetailMemberMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/click_detail_member_merge_fields_value_addr1")
    autoload :ClickDetailMemberMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/click_detail_member_merge_fields_value")
    autoload :ClickDetailMember, ::File.join(__dir__, "mailchimp/types/click_detail_member")
    autoload :EmailActivityLinksItemMethod, ::File.join(__dir__, "mailchimp/types/email_activity_links_item_method")
    autoload :EmailActivityLinksItem, ::File.join(__dir__, "mailchimp/types/email_activity_links_item")
    autoload :EmailActivityActivityItem, ::File.join(__dir__, "mailchimp/types/email_activity_activity_item")
    autoload :EmailActivity, ::File.join(__dir__, "mailchimp/types/email_activity")
    autoload :OpenActivityLinksItemMethod, ::File.join(__dir__, "mailchimp/types/open_activity_links_item_method")
    autoload :OpenActivityLinksItem, ::File.join(__dir__, "mailchimp/types/open_activity_links_item")
    autoload :OpenActivityMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/open_activity_merge_fields_value_addr1")
    autoload :OpenActivityMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/open_activity_merge_fields_value")
    autoload :OpenActivityOpensItem, ::File.join(__dir__, "mailchimp/types/open_activity_opens_item")
    autoload :OpenActivity, ::File.join(__dir__, "mailchimp/types/open_activity")
    autoload :SentToLinksItemMethod, ::File.join(__dir__, "mailchimp/types/sent_to_links_item_method")
    autoload :SentToLinksItem, ::File.join(__dir__, "mailchimp/types/sent_to_links_item")
    autoload :SentToAbsplitGroup, ::File.join(__dir__, "mailchimp/types/sent_to_absplit_group")
    autoload :SentToMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/sent_to_merge_fields_value_addr1")
    autoload :SentToMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/sent_to_merge_fields_value")
    autoload :SentToStatus, ::File.join(__dir__, "mailchimp/types/sent_to_status")
    autoload :SentTo, ::File.join(__dir__, "mailchimp/types/sent_to")
    autoload :UnsubscribesLinksItemMethod, ::File.join(__dir__, "mailchimp/types/unsubscribes_links_item_method")
    autoload :UnsubscribesLinksItem, ::File.join(__dir__, "mailchimp/types/unsubscribes_links_item")
    autoload :UnsubscribesMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/types/unsubscribes_merge_fields_value_addr1")
    autoload :UnsubscribesMergeFieldsValue, ::File.join(__dir__, "mailchimp/types/unsubscribes_merge_fields_value")
    autoload :Unsubscribes, ::File.join(__dir__, "mailchimp/types/unsubscribes")
    autoload :SmsCampaignCampaignSegmentsInclusionsItem, ::File.join(__dir__, "mailchimp/types/sms_campaign_campaign_segments_inclusions_item")
    autoload :SmsCampaignCampaignSegmentsExclusionsItem, ::File.join(__dir__, "mailchimp/types/sms_campaign_campaign_segments_exclusions_item")
    autoload :SmsCampaignCampaignSegments, ::File.join(__dir__, "mailchimp/types/sms_campaign_campaign_segments")
    autoload :SmsCampaignLinksItemMethod, ::File.join(__dir__, "mailchimp/types/sms_campaign_links_item_method")
    autoload :SmsCampaignLinksItem, ::File.join(__dir__, "mailchimp/types/sms_campaign_links_item")
    autoload :SmsCampaign, ::File.join(__dir__, "mailchimp/types/sms_campaign")
    autoload :TemplateInstanceLinksItemMethod, ::File.join(__dir__, "mailchimp/types/template_instance_links_item_method")
    autoload :TemplateInstanceLinksItem, ::File.join(__dir__, "mailchimp/types/template_instance_links_item")
    autoload :TemplateInstanceContentType, ::File.join(__dir__, "mailchimp/types/template_instance_content_type")
    autoload :TemplateInstance, ::File.join(__dir__, "mailchimp/types/template_instance")
    autoload :ContentTooLargeErrorBody, ::File.join(__dir__, "mailchimp/types/content_too_large_error_body")
    autoload :CampaignLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaign_links_item_method")
    autoload :CampaignLinksItem, ::File.join(__dir__, "mailchimp/types/campaign_links_item")
    autoload :CampaignDeliveryStatusStatus, ::File.join(__dir__, "mailchimp/types/campaign_delivery_status_status")
    autoload :CampaignDeliveryStatus, ::File.join(__dir__, "mailchimp/types/campaign_delivery_status")
    autoload :CampaignRecipientsSegmentOptsMatch, ::File.join(__dir__, "mailchimp/types/campaign_recipients_segment_opts_match")
    autoload :CampaignRecipientsSegmentOptsSavedSegmentID, ::File.join(__dir__, "mailchimp/types/campaign_recipients_segment_opts_saved_segment_id")
    autoload :CampaignRecipientsSegmentOpts, ::File.join(__dir__, "mailchimp/types/campaign_recipients_segment_opts")
    autoload :CampaignRecipientsSegmentsExcludedItem, ::File.join(__dir__, "mailchimp/types/campaign_recipients_segments_excluded_item")
    autoload :CampaignRecipientsSegmentsTargetsItem, ::File.join(__dir__, "mailchimp/types/campaign_recipients_segments_targets_item")
    autoload :CampaignRecipientsSegments, ::File.join(__dir__, "mailchimp/types/campaign_recipients_segments")
    autoload :CampaignRecipients, ::File.join(__dir__, "mailchimp/types/campaign_recipients")
    autoload :CampaignReportSummaryEcommerce, ::File.join(__dir__, "mailchimp/types/campaign_report_summary_ecommerce")
    autoload :CampaignReportSummary, ::File.join(__dir__, "mailchimp/types/campaign_report_summary")
    autoload :CampaignRssOptsFrequency, ::File.join(__dir__, "mailchimp/types/campaign_rss_opts_frequency")
    autoload :CampaignRssOptsScheduleDailySend, ::File.join(__dir__, "mailchimp/types/campaign_rss_opts_schedule_daily_send")
    autoload :CampaignRssOptsScheduleWeeklySendDay, ::File.join(__dir__, "mailchimp/types/campaign_rss_opts_schedule_weekly_send_day")
    autoload :CampaignRssOptsSchedule, ::File.join(__dir__, "mailchimp/types/campaign_rss_opts_schedule")
    autoload :CampaignRssOpts, ::File.join(__dir__, "mailchimp/types/campaign_rss_opts")
    autoload :CampaignSettings, ::File.join(__dir__, "mailchimp/types/campaign_settings")
    autoload :CampaignSocialCard, ::File.join(__dir__, "mailchimp/types/campaign_social_card")
    autoload :CampaignStatus, ::File.join(__dir__, "mailchimp/types/campaign_status")
    autoload :CampaignType, ::File.join(__dir__, "mailchimp/types/campaign_type")
    autoload :CampaignVariateSettingsCombinationsItem, ::File.join(__dir__, "mailchimp/types/campaign_variate_settings_combinations_item")
    autoload :CampaignVariateSettingsWinnerCriteria, ::File.join(__dir__, "mailchimp/types/campaign_variate_settings_winner_criteria")
    autoload :CampaignVariateSettings, ::File.join(__dir__, "mailchimp/types/campaign_variate_settings")
    autoload :Campaign, ::File.join(__dir__, "mailchimp/types/campaign")
    autoload :SegmentDefinitionContactsEmailMarketingItemConsent, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_email_marketing_item_consent")
    autoload :SegmentDefinitionContactsEmailMarketingItemReason, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_email_marketing_item_reason")
    autoload :SegmentDefinitionContactsEmailMarketingItem, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_email_marketing_item")
    autoload :SegmentDefinitionContactsEmailTransactionalItem, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_email_transactional_item")
    autoload :SegmentDefinitionContactsEmail, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_email")
    autoload :SegmentDefinitionContactsSmsMarketingItemConsent, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_sms_marketing_item_consent")
    autoload :SegmentDefinitionContactsSmsMarketingItemReason, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_sms_marketing_item_reason")
    autoload :SegmentDefinitionContactsSmsMarketingItem, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_sms_marketing_item")
    autoload :SegmentDefinitionContactsSmsTransactionalItem, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_sms_transactional_item")
    autoload :SegmentDefinitionContactsSms, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_sms")
    autoload :SegmentDefinitionContactsWhatsappMarketingItemConsent, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_whatsapp_marketing_item_consent")
    autoload :SegmentDefinitionContactsWhatsappMarketingItemReason, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_whatsapp_marketing_item_reason")
    autoload :SegmentDefinitionContactsWhatsappMarketingItem, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_whatsapp_marketing_item")
    autoload :SegmentDefinitionContactsWhatsappTransactionalItem, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_whatsapp_transactional_item")
    autoload :SegmentDefinitionContactsWhatsapp, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts_whatsapp")
    autoload :SegmentDefinitionContacts, ::File.join(__dir__, "mailchimp/types/segment_definition_contacts")
    autoload :SegmentDefinitionLocation, ::File.join(__dir__, "mailchimp/types/segment_definition_location")
    autoload :SegmentDefinitionMatch, ::File.join(__dir__, "mailchimp/types/segment_definition_match")
    autoload :SegmentDefinitionValueOp, ::File.join(__dir__, "mailchimp/types/segment_definition_value_op")
    autoload :SegmentDefinition, ::File.join(__dir__, "mailchimp/types/segment_definition")
    autoload :CampaignContentLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaign_content_links_item_method")
    autoload :CampaignContentLinksItem, ::File.join(__dir__, "mailchimp/types/campaign_content_links_item")
    autoload :CampaignContentVariateContentsItem, ::File.join(__dir__, "mailchimp/types/campaign_content_variate_contents_item")
    autoload :CampaignContent, ::File.join(__dir__, "mailchimp/types/campaign_content")
    autoload :EcommerceStoresCartsPatchAddress, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_carts_patch_address")
    autoload :EcommerceStoresCartsPatchTotalSpent, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_carts_patch_total_spent")
    autoload :EcommerceStoresCartsPatch, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_carts_patch")
    autoload :CampaignFoldersLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaign_folders_links_item_method")
    autoload :CampaignFoldersLinksItem, ::File.join(__dir__, "mailchimp/types/campaign_folders_links_item")
    autoload :CampaignFoldersFoldersItemLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaign_folders_folders_item_links_item_method")
    autoload :CampaignFoldersFoldersItemLinksItem, ::File.join(__dir__, "mailchimp/types/campaign_folders_folders_item_links_item")
    autoload :CampaignFoldersFoldersItem, ::File.join(__dir__, "mailchimp/types/campaign_folders_folders_item")
    autoload :CampaignFolders, ::File.join(__dir__, "mailchimp/types/campaign_folders")
    autoload :SurveySectionRequestType, ::File.join(__dir__, "mailchimp/types/survey_section_request_type")
    autoload :SurveySectionRequestQuestionType, ::File.join(__dir__, "mailchimp/types/survey_section_request_question_type")
    autoload :SurveySectionRequestQuestionOptionsItem, ::File.join(__dir__, "mailchimp/types/survey_section_request_question_options_item")
    autoload :SurveySectionRequestQuestion, ::File.join(__dir__, "mailchimp/types/survey_section_request_question")
    autoload :SurveySectionRequest, ::File.join(__dir__, "mailchimp/types/survey_section_request")
    autoload :CampaignFeedbackLinksItemMethod, ::File.join(__dir__, "mailchimp/types/campaign_feedback_links_item_method")
    autoload :CampaignFeedbackLinksItem, ::File.join(__dir__, "mailchimp/types/campaign_feedback_links_item")
    autoload :CampaignFeedbackSource, ::File.join(__dir__, "mailchimp/types/campaign_feedback_source")
    autoload :CampaignFeedback, ::File.join(__dir__, "mailchimp/types/campaign_feedback")
    autoload :AddWebhookEvents, ::File.join(__dir__, "mailchimp/types/add_webhook_events")
    autoload :AddWebhookSources, ::File.join(__dir__, "mailchimp/types/add_webhook_sources")
    autoload :AddWebhook, ::File.join(__dir__, "mailchimp/types/add_webhook")
    autoload :SubscriberInAutomationQueueLinksItemItemMethod, ::File.join(__dir__, "mailchimp/types/subscriber_in_automation_queue_links_item_item_method")
    autoload :SubscriberInAutomationQueueLinksItemItem, ::File.join(__dir__, "mailchimp/types/subscriber_in_automation_queue_links_item_item")
    autoload :SubscriberInAutomationQueue, ::File.join(__dir__, "mailchimp/types/subscriber_in_automation_queue")
    autoload :SmsCampaignContentMediaItem, ::File.join(__dir__, "mailchimp/types/sms_campaign_content_media_item")
    autoload :SmsCampaignContentSource, ::File.join(__dir__, "mailchimp/types/sms_campaign_content_source")
    autoload :SmsCampaignContentProperties, ::File.join(__dir__, "mailchimp/types/sms_campaign_content_properties")
    autoload :SmsCampaignContentLinksItemMethod, ::File.join(__dir__, "mailchimp/types/sms_campaign_content_links_item_method")
    autoload :SmsCampaignContentLinksItem, ::File.join(__dir__, "mailchimp/types/sms_campaign_content_links_item")
    autoload :SmsCampaignContent, ::File.join(__dir__, "mailchimp/types/sms_campaign_content")
    autoload :EcommerceStoresCartsPostAddress, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_carts_post_address")
    autoload :EcommerceStoresCartsPost, ::File.join(__dir__, "mailchimp/types/ecommerce_stores_carts_post")
  end

  module Segments
    module Types
      autoload :GetSegmentListRequestSortField, ::File.join(__dir__, "mailchimp/segments/types/get_segment_list_request_sort_field")
      autoload :GetSegmentListRequestSortDir, ::File.join(__dir__, "mailchimp/segments/types/get_segment_list_request_sort_dir")
      autoload :GetSegmentListResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/segments/types/get_segment_list_response_links_item_method")
      autoload :GetSegmentListResponseLinksItem, ::File.join(__dir__, "mailchimp/segments/types/get_segment_list_response_links_item")
      autoload :GetSegmentListResponseSegmentsItem, ::File.join(__dir__, "mailchimp/segments/types/get_segment_list_response_segments_item")
      autoload :GetSegmentListResponse, ::File.join(__dir__, "mailchimp/segments/types/get_segment_list_response")
      autoload :CreateSegmentResponse, ::File.join(__dir__, "mailchimp/segments/types/create_segment_response")
      autoload :GetSegmentResponse, ::File.join(__dir__, "mailchimp/segments/types/get_segment_response")
      autoload :UpdateSegmentResponse, ::File.join(__dir__, "mailchimp/segments/types/update_segment_response")
      autoload :CreateSegmentSnapshotResponseStatus, ::File.join(__dir__, "mailchimp/segments/types/create_segment_snapshot_response_status")
      autoload :CreateSegmentSnapshotResponse, ::File.join(__dir__, "mailchimp/segments/types/create_segment_snapshot_response")
      autoload :GetSegmentSnapshotResponseStatus, ::File.join(__dir__, "mailchimp/segments/types/get_segment_snapshot_response_status")
      autoload :GetSegmentSnapshotResponse, ::File.join(__dir__, "mailchimp/segments/types/get_segment_snapshot_response")
      autoload :GetSegmentSnapshotContactIDListResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/segments/types/get_segment_snapshot_contact_id_list_response_links_item_method")
      autoload :GetSegmentSnapshotContactIDListResponseLinksItem, ::File.join(__dir__, "mailchimp/segments/types/get_segment_snapshot_contact_id_list_response_links_item")
      autoload :GetSegmentSnapshotContactIDListResponseMembersItem, ::File.join(__dir__, "mailchimp/segments/types/get_segment_snapshot_contact_id_list_response_members_item")
      autoload :GetSegmentSnapshotContactIDListResponse, ::File.join(__dir__, "mailchimp/segments/types/get_segment_snapshot_contact_id_list_response")
      autoload :GetSegmentCountResponse, ::File.join(__dir__, "mailchimp/segments/types/get_segment_count_response")
    end
  end

  module AuthorizedApps
    module Types
      autoload :ListAuthorizedAppsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/authorized_apps/types/list_authorized_apps_response_links_item_method")
      autoload :ListAuthorizedAppsResponseLinksItem, ::File.join(__dir__, "mailchimp/authorized_apps/types/list_authorized_apps_response_links_item")
      autoload :ListAuthorizedAppsResponseAppsItemLinksItemMethod, ::File.join(__dir__, "mailchimp/authorized_apps/types/list_authorized_apps_response_apps_item_links_item_method")
      autoload :ListAuthorizedAppsResponseAppsItemLinksItem, ::File.join(__dir__, "mailchimp/authorized_apps/types/list_authorized_apps_response_apps_item_links_item")
      autoload :ListAuthorizedAppsResponseAppsItem, ::File.join(__dir__, "mailchimp/authorized_apps/types/list_authorized_apps_response_apps_item")
      autoload :ListAuthorizedAppsResponse, ::File.join(__dir__, "mailchimp/authorized_apps/types/list_authorized_apps_response")
      autoload :GetAuthorizedAppsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/authorized_apps/types/get_authorized_apps_response_links_item_method")
      autoload :GetAuthorizedAppsResponseLinksItem, ::File.join(__dir__, "mailchimp/authorized_apps/types/get_authorized_apps_response_links_item")
      autoload :GetAuthorizedAppsResponse, ::File.join(__dir__, "mailchimp/authorized_apps/types/get_authorized_apps_response")
    end
  end

  module Automations
    module Types
      autoload :ListAutomationsRequestStatus, ::File.join(__dir__, "mailchimp/automations/types/list_automations_request_status")
      autoload :ListAutomationsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/automations/types/list_automations_response_links_item_method")
      autoload :ListAutomationsResponseLinksItem, ::File.join(__dir__, "mailchimp/automations/types/list_automations_response_links_item")
      autoload :ListAutomationsResponse, ::File.join(__dir__, "mailchimp/automations/types/list_automations_response")
      autoload :CreateAutomationsRequestRecipients, ::File.join(__dir__, "mailchimp/automations/types/create_automations_request_recipients")
      autoload :CreateAutomationsRequestSettings, ::File.join(__dir__, "mailchimp/automations/types/create_automations_request_settings")
      autoload :CreateAutomationsRequestTriggerSettingsWorkflowType, ::File.join(__dir__, "mailchimp/automations/types/create_automations_request_trigger_settings_workflow_type")
      autoload :CreateAutomationsRequestTriggerSettings, ::File.join(__dir__, "mailchimp/automations/types/create_automations_request_trigger_settings")
      autoload :ListEmailsAutomationsResponseLinksItemItemMethod, ::File.join(__dir__, "mailchimp/automations/types/list_emails_automations_response_links_item_item_method")
      autoload :ListEmailsAutomationsResponseLinksItemItem, ::File.join(__dir__, "mailchimp/automations/types/list_emails_automations_response_links_item_item")
      autoload :ListEmailsAutomationsResponse, ::File.join(__dir__, "mailchimp/automations/types/list_emails_automations_response")
      autoload :UpdateEmailAutomationsRequestDelayAction, ::File.join(__dir__, "mailchimp/automations/types/update_email_automations_request_delay_action")
      autoload :UpdateEmailAutomationsRequestDelayDirection, ::File.join(__dir__, "mailchimp/automations/types/update_email_automations_request_delay_direction")
      autoload :UpdateEmailAutomationsRequestDelayType, ::File.join(__dir__, "mailchimp/automations/types/update_email_automations_request_delay_type")
      autoload :UpdateEmailAutomationsRequestDelay, ::File.join(__dir__, "mailchimp/automations/types/update_email_automations_request_delay")
      autoload :UpdateEmailAutomationsRequestSettings, ::File.join(__dir__, "mailchimp/automations/types/update_email_automations_request_settings")
      autoload :ListEmailQueueAutomationsResponseLinksItemItemMethod, ::File.join(__dir__, "mailchimp/automations/types/list_email_queue_automations_response_links_item_item_method")
      autoload :ListEmailQueueAutomationsResponseLinksItemItem, ::File.join(__dir__, "mailchimp/automations/types/list_email_queue_automations_response_links_item_item")
      autoload :ListEmailQueueAutomationsResponseQueueItemLinksItemItemMethod, ::File.join(__dir__, "mailchimp/automations/types/list_email_queue_automations_response_queue_item_links_item_item_method")
      autoload :ListEmailQueueAutomationsResponseQueueItemLinksItemItem, ::File.join(__dir__, "mailchimp/automations/types/list_email_queue_automations_response_queue_item_links_item_item")
      autoload :ListEmailQueueAutomationsResponseQueueItem, ::File.join(__dir__, "mailchimp/automations/types/list_email_queue_automations_response_queue_item")
      autoload :ListEmailQueueAutomationsResponse, ::File.join(__dir__, "mailchimp/automations/types/list_email_queue_automations_response")
      autoload :ListRemovedSubscribersAutomationsResponseLinksItemItemMethod, ::File.join(__dir__, "mailchimp/automations/types/list_removed_subscribers_automations_response_links_item_item_method")
      autoload :ListRemovedSubscribersAutomationsResponseLinksItemItem, ::File.join(__dir__, "mailchimp/automations/types/list_removed_subscribers_automations_response_links_item_item")
      autoload :ListRemovedSubscribersAutomationsResponse, ::File.join(__dir__, "mailchimp/automations/types/list_removed_subscribers_automations_response")
    end
  end

  module BatchWebhooks
    module Types
      autoload :ListBatchWebhooksResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/batch_webhooks/types/list_batch_webhooks_response_links_item_method")
      autoload :ListBatchWebhooksResponseLinksItem, ::File.join(__dir__, "mailchimp/batch_webhooks/types/list_batch_webhooks_response_links_item")
      autoload :ListBatchWebhooksResponse, ::File.join(__dir__, "mailchimp/batch_webhooks/types/list_batch_webhooks_response")
      autoload :CreateBatchWebhooksResponse, ::File.join(__dir__, "mailchimp/batch_webhooks/types/create_batch_webhooks_response")
    end
  end

  module Batches
    module Types
      autoload :ListBatchesResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/batches/types/list_batches_response_links_item_method")
      autoload :ListBatchesResponseLinksItem, ::File.join(__dir__, "mailchimp/batches/types/list_batches_response_links_item")
      autoload :ListBatchesResponse, ::File.join(__dir__, "mailchimp/batches/types/list_batches_response")
      autoload :CreateBatchesRequestOperationsItemHeaders, ::File.join(__dir__, "mailchimp/batches/types/create_batches_request_operations_item_headers")
      autoload :CreateBatchesRequestOperationsItemMethod, ::File.join(__dir__, "mailchimp/batches/types/create_batches_request_operations_item_method")
      autoload :CreateBatchesRequestOperationsItemParams, ::File.join(__dir__, "mailchimp/batches/types/create_batches_request_operations_item_params")
      autoload :CreateBatchesRequestOperationsItem, ::File.join(__dir__, "mailchimp/batches/types/create_batches_request_operations_item")
    end
  end

  module CampaignFolders
    module Types
      autoload :GetCampaignFoldersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/campaign_folders/types/get_campaign_folders_response_links_item_method")
      autoload :GetCampaignFoldersResponseLinksItem, ::File.join(__dir__, "mailchimp/campaign_folders/types/get_campaign_folders_response_links_item")
      autoload :GetCampaignFoldersResponse, ::File.join(__dir__, "mailchimp/campaign_folders/types/get_campaign_folders_response")
      autoload :UpdateCampaignFoldersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/campaign_folders/types/update_campaign_folders_response_links_item_method")
      autoload :UpdateCampaignFoldersResponseLinksItem, ::File.join(__dir__, "mailchimp/campaign_folders/types/update_campaign_folders_response_links_item")
      autoload :UpdateCampaignFoldersResponse, ::File.join(__dir__, "mailchimp/campaign_folders/types/update_campaign_folders_response")
    end
  end

  module Campaigns
    module Types
      autoload :ListCampaignsRequestType, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_request_type")
      autoload :ListCampaignsRequestStatus, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_request_status")
      autoload :ListCampaignsRequestSortField, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_request_sort_field")
      autoload :ListCampaignsRequestSortDir, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_request_sort_dir")
      autoload :ListCampaignsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_response_links_item_method")
      autoload :ListCampaignsResponseLinksItem, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_response_links_item")
      autoload :ListCampaignsResponse, ::File.join(__dir__, "mailchimp/campaigns/types/list_campaigns_response")
      autoload :CreateCampaignsRequestContentType, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_content_type")
      autoload :CreateCampaignsRequestRecipientsSegmentOptsMatch, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_recipients_segment_opts_match")
      autoload :CreateCampaignsRequestRecipientsSegmentOpts, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_recipients_segment_opts")
      autoload :CreateCampaignsRequestRecipientsSegments, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_recipients_segments")
      autoload :CreateCampaignsRequestRecipients, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_recipients")
      autoload :CreateCampaignsRequestRssOptsFrequency, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_rss_opts_frequency")
      autoload :CreateCampaignsRequestRssOptsScheduleDailySend, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_rss_opts_schedule_daily_send")
      autoload :CreateCampaignsRequestRssOptsScheduleWeeklySendDay, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_rss_opts_schedule_weekly_send_day")
      autoload :CreateCampaignsRequestRssOptsSchedule, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_rss_opts_schedule")
      autoload :CreateCampaignsRequestRssOpts, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_rss_opts")
      autoload :CreateCampaignsRequestSettings, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_settings")
      autoload :CreateCampaignsRequestSocialCard, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_social_card")
      autoload :CreateCampaignsRequestType, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_type")
      autoload :CreateCampaignsRequestVariateSettingsSendTimesItem, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_variate_settings_send_times_item")
      autoload :CreateCampaignsRequestVariateSettingsWinnerCriteria, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_variate_settings_winner_criteria")
      autoload :CreateCampaignsRequestVariateSettings, ::File.join(__dir__, "mailchimp/campaigns/types/create_campaigns_request_variate_settings")
      autoload :UpdateCampaignsRequestRecipientsSegmentOptsMatch, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_recipients_segment_opts_match")
      autoload :UpdateCampaignsRequestRecipientsSegmentOptsSavedSegmentID, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_recipients_segment_opts_saved_segment_id")
      autoload :UpdateCampaignsRequestRecipientsSegmentOpts, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_recipients_segment_opts")
      autoload :UpdateCampaignsRequestRecipientsSegments, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_recipients_segments")
      autoload :UpdateCampaignsRequestRecipients, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_recipients")
      autoload :UpdateCampaignsRequestRssOptsFrequency, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_rss_opts_frequency")
      autoload :UpdateCampaignsRequestRssOptsScheduleDailySend, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_rss_opts_schedule_daily_send")
      autoload :UpdateCampaignsRequestRssOptsScheduleWeeklySendDay, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_rss_opts_schedule_weekly_send_day")
      autoload :UpdateCampaignsRequestRssOptsSchedule, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_rss_opts_schedule")
      autoload :UpdateCampaignsRequestRssOpts, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_rss_opts")
      autoload :UpdateCampaignsRequestSettings, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_settings")
      autoload :UpdateCampaignsRequestSocialCard, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_social_card")
      autoload :UpdateCampaignsRequestVariateSettingsSendTimesItem, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_variate_settings_send_times_item")
      autoload :UpdateCampaignsRequestVariateSettingsWinnerCriteria, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_variate_settings_winner_criteria")
      autoload :UpdateCampaignsRequestVariateSettings, ::File.join(__dir__, "mailchimp/campaigns/types/update_campaigns_request_variate_settings")
      autoload :CreateActionCreateResendCampaignsRequestShortcutType, ::File.join(__dir__, "mailchimp/campaigns/types/create_action_create_resend_campaigns_request_shortcut_type")
      autoload :CreateActionScheduleCampaignsRequestBatchDelivery, ::File.join(__dir__, "mailchimp/campaigns/types/create_action_schedule_campaigns_request_batch_delivery")
      autoload :CreateActionTestCampaignsRequestSendType, ::File.join(__dir__, "mailchimp/campaigns/types/create_action_test_campaigns_request_send_type")
      autoload :ListFeedbackCampaignsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response_links_item_method")
      autoload :ListFeedbackCampaignsResponseLinksItem, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response_links_item")
      autoload :ListFeedbackCampaignsResponseFeedbackItemLinksItemMethod, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response_feedback_item_links_item_method")
      autoload :ListFeedbackCampaignsResponseFeedbackItemLinksItem, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response_feedback_item_links_item")
      autoload :ListFeedbackCampaignsResponseFeedbackItemSource, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response_feedback_item_source")
      autoload :ListFeedbackCampaignsResponseFeedbackItem, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response_feedback_item")
      autoload :ListFeedbackCampaignsResponse, ::File.join(__dir__, "mailchimp/campaigns/types/list_feedback_campaigns_response")
      autoload :CreateFeedbackCampaignsResponse, ::File.join(__dir__, "mailchimp/campaigns/types/create_feedback_campaigns_response")
      autoload :ListSendChecklistCampaignsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/campaigns/types/list_send_checklist_campaigns_response_links_item_method")
      autoload :ListSendChecklistCampaignsResponseLinksItem, ::File.join(__dir__, "mailchimp/campaigns/types/list_send_checklist_campaigns_response_links_item")
      autoload :ListSendChecklistCampaignsResponseItemsItemType, ::File.join(__dir__, "mailchimp/campaigns/types/list_send_checklist_campaigns_response_items_item_type")
      autoload :ListSendChecklistCampaignsResponseItemsItem, ::File.join(__dir__, "mailchimp/campaigns/types/list_send_checklist_campaigns_response_items_item")
      autoload :ListSendChecklistCampaignsResponse, ::File.join(__dir__, "mailchimp/campaigns/types/list_send_checklist_campaigns_response")
    end
  end

  module ConnectedSites
    module Types
      autoload :ListConnectedSitesResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/connected_sites/types/list_connected_sites_response_links_item_method")
      autoload :ListConnectedSitesResponseLinksItem, ::File.join(__dir__, "mailchimp/connected_sites/types/list_connected_sites_response_links_item")
      autoload :ListConnectedSitesResponse, ::File.join(__dir__, "mailchimp/connected_sites/types/list_connected_sites_response")
    end
  end

  module Conversations
    module Types
      autoload :ListConversationsRequestHasUnreadMessages, ::File.join(__dir__, "mailchimp/conversations/types/list_conversations_request_has_unread_messages")
      autoload :ListConversationsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/conversations/types/list_conversations_response_links_item_method")
      autoload :ListConversationsResponseLinksItem, ::File.join(__dir__, "mailchimp/conversations/types/list_conversations_response_links_item")
      autoload :ListConversationsResponse, ::File.join(__dir__, "mailchimp/conversations/types/list_conversations_response")
      autoload :ListMessagesConversationsRequestIsRead, ::File.join(__dir__, "mailchimp/conversations/types/list_messages_conversations_request_is_read")
      autoload :ListMessagesConversationsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/conversations/types/list_messages_conversations_response_links_item_method")
      autoload :ListMessagesConversationsResponseLinksItem, ::File.join(__dir__, "mailchimp/conversations/types/list_messages_conversations_response_links_item")
      autoload :ListMessagesConversationsResponse, ::File.join(__dir__, "mailchimp/conversations/types/list_messages_conversations_response")
    end
  end

  module Ecommerce
    module Types
      autoload :ListEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_ecommerce_response_links_item_method")
      autoload :ListEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_ecommerce_response_links_item")
      autoload :ListEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_ecommerce_response")
      autoload :ListOrdersEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_orders_ecommerce_response_links_item_method")
      autoload :ListOrdersEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_orders_ecommerce_response_links_item")
      autoload :ListOrdersEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_orders_ecommerce_response")
      autoload :ListStoresEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_stores_ecommerce_response_links_item_method")
      autoload :ListStoresEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_stores_ecommerce_response_links_item")
      autoload :ListStoresEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_stores_ecommerce_response")
      autoload :CreateStoreEcommerceRequestAddressLatitude, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_ecommerce_request_address_latitude")
      autoload :CreateStoreEcommerceRequestAddressLongitude, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_ecommerce_request_address_longitude")
      autoload :CreateStoreEcommerceRequestAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_ecommerce_request_address")
      autoload :UpdateStoreEcommerceRequestAddressLatitude, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_ecommerce_request_address_latitude")
      autoload :UpdateStoreEcommerceRequestAddressLongitude, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_ecommerce_request_address_longitude")
      autoload :UpdateStoreEcommerceRequestAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_ecommerce_request_address")
      autoload :ListStoreCartsEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_carts_ecommerce_response_links_item_method")
      autoload :ListStoreCartsEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_carts_ecommerce_response_links_item")
      autoload :ListStoreCartsEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_carts_ecommerce_response")
      autoload :CreateStoreCartEcommerceRequestID, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_cart_ecommerce_request_id")
      autoload :CreateStoreCartEcommerceRequestLinesItemPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_cart_ecommerce_request_lines_item_price")
      autoload :CreateStoreCartEcommerceRequestLinesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_cart_ecommerce_request_lines_item")
      autoload :CreateStoreCartEcommerceRequestOrderTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_cart_ecommerce_request_order_total")
      autoload :CreateStoreCartEcommerceRequestTaxTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_cart_ecommerce_request_tax_total")
      autoload :UpdateStoreCartEcommerceRequestID, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_cart_ecommerce_request_id")
      autoload :UpdateStoreCartEcommerceRequestLinesItemPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_cart_ecommerce_request_lines_item_price")
      autoload :UpdateStoreCartEcommerceRequestLinesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_cart_ecommerce_request_lines_item")
      autoload :UpdateStoreCartEcommerceRequestOrderTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_cart_ecommerce_request_order_total")
      autoload :UpdateStoreCartEcommerceRequestTaxTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_cart_ecommerce_request_tax_total")
      autoload :ListStoreCartLinesEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_cart_lines_ecommerce_response_links_item_method")
      autoload :ListStoreCartLinesEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_cart_lines_ecommerce_response_links_item")
      autoload :ListStoreCartLinesEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_cart_lines_ecommerce_response")
      autoload :CreateStoreCartLineEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_cart_line_ecommerce_request_price")
      autoload :UpdateStoreCartLineEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_cart_line_ecommerce_request_price")
      autoload :ListStoreCustomersEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_customers_ecommerce_response_links_item_method")
      autoload :ListStoreCustomersEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_customers_ecommerce_response_links_item")
      autoload :ListStoreCustomersEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_customers_ecommerce_response")
      autoload :CreateStoreCustomerEcommerceRequestAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_customer_ecommerce_request_address")
      autoload :CreateStoreCustomerEcommerceRequestTotalSpent, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_customer_ecommerce_request_total_spent")
      autoload :UpsertStoreCustomerEcommerceRequestAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_customer_ecommerce_request_address")
      autoload :UpsertStoreCustomerEcommerceRequestTotalSpent, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_customer_ecommerce_request_total_spent")
      autoload :ListStoreOrdersEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_orders_ecommerce_response_links_item_method")
      autoload :ListStoreOrdersEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_orders_ecommerce_response_links_item")
      autoload :ListStoreOrdersEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_orders_ecommerce_response")
      autoload :CreateStoreOrderEcommerceRequestBillingAddressLatitude, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_billing_address_latitude")
      autoload :CreateStoreOrderEcommerceRequestBillingAddressLongitude, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_billing_address_longitude")
      autoload :CreateStoreOrderEcommerceRequestBillingAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_billing_address")
      autoload :CreateStoreOrderEcommerceRequestCartID, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_cart_id")
      autoload :CreateStoreOrderEcommerceRequestDiscountTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_discount_total")
      autoload :CreateStoreOrderEcommerceRequestLinesItemDiscount, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_lines_item_discount")
      autoload :CreateStoreOrderEcommerceRequestLinesItemPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_lines_item_price")
      autoload :CreateStoreOrderEcommerceRequestLinesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_lines_item")
      autoload :CreateStoreOrderEcommerceRequestOrderTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_order_total")
      autoload :CreateStoreOrderEcommerceRequestOutreach, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_outreach")
      autoload :CreateStoreOrderEcommerceRequestPromosItemAmountDiscounted, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_promos_item_amount_discounted")
      autoload :CreateStoreOrderEcommerceRequestPromosItemType, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_promos_item_type")
      autoload :CreateStoreOrderEcommerceRequestPromosItem, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_promos_item")
      autoload :CreateStoreOrderEcommerceRequestShippingAddressLatitude, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_shipping_address_latitude")
      autoload :CreateStoreOrderEcommerceRequestShippingAddressLongitude, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_shipping_address_longitude")
      autoload :CreateStoreOrderEcommerceRequestShippingAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_shipping_address")
      autoload :CreateStoreOrderEcommerceRequestShippingTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_shipping_total")
      autoload :CreateStoreOrderEcommerceRequestTaxTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_tax_total")
      autoload :CreateStoreOrderEcommerceRequestTrackingCode, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_ecommerce_request_tracking_code")
      autoload :UpdateStoreOrderEcommerceRequestBillingAddressLatitude, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_billing_address_latitude")
      autoload :UpdateStoreOrderEcommerceRequestBillingAddressLongitude, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_billing_address_longitude")
      autoload :UpdateStoreOrderEcommerceRequestBillingAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_billing_address")
      autoload :UpdateStoreOrderEcommerceRequestCartID, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_cart_id")
      autoload :UpdateStoreOrderEcommerceRequestDiscountTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_discount_total")
      autoload :UpdateStoreOrderEcommerceRequestLinesItemDiscount, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_lines_item_discount")
      autoload :UpdateStoreOrderEcommerceRequestLinesItemPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_lines_item_price")
      autoload :UpdateStoreOrderEcommerceRequestLinesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_lines_item")
      autoload :UpdateStoreOrderEcommerceRequestOrderTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_order_total")
      autoload :UpdateStoreOrderEcommerceRequestOutreach, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_outreach")
      autoload :UpdateStoreOrderEcommerceRequestPromosItemAmountDiscounted, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_promos_item_amount_discounted")
      autoload :UpdateStoreOrderEcommerceRequestPromosItemType, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_promos_item_type")
      autoload :UpdateStoreOrderEcommerceRequestPromosItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_promos_item")
      autoload :UpdateStoreOrderEcommerceRequestShippingAddressLatitude, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_shipping_address_latitude")
      autoload :UpdateStoreOrderEcommerceRequestShippingAddressLongitude, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_shipping_address_longitude")
      autoload :UpdateStoreOrderEcommerceRequestShippingAddress, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_shipping_address")
      autoload :UpdateStoreOrderEcommerceRequestShippingTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_shipping_total")
      autoload :UpdateStoreOrderEcommerceRequestTaxTotal, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_tax_total")
      autoload :UpdateStoreOrderEcommerceRequestTrackingCode, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_ecommerce_request_tracking_code")
      autoload :ListStoreOrderLinesEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_order_lines_ecommerce_response_links_item_method")
      autoload :ListStoreOrderLinesEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_order_lines_ecommerce_response_links_item")
      autoload :ListStoreOrderLinesEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_order_lines_ecommerce_response")
      autoload :CreateStoreOrderLineEcommerceRequestDiscount, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_line_ecommerce_request_discount")
      autoload :CreateStoreOrderLineEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_order_line_ecommerce_request_price")
      autoload :UpdateStoreOrderLineEcommerceRequestDiscount, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_line_ecommerce_request_discount")
      autoload :UpdateStoreOrderLineEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_order_line_ecommerce_request_price")
      autoload :ListStoreProductsEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_products_ecommerce_response_links_item_method")
      autoload :ListStoreProductsEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_products_ecommerce_response_links_item")
      autoload :ListStoreProductsEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_products_ecommerce_response")
      autoload :UpsertStoreProductEcommerceRequestID, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request_id")
      autoload :UpsertStoreProductEcommerceRequestImagesItemVariantIDsItem, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request_images_item_variant_ids_item")
      autoload :UpsertStoreProductEcommerceRequestImagesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request_images_item")
      autoload :UpsertStoreProductEcommerceRequestVariantsItemID, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request_variants_item_id")
      autoload :UpsertStoreProductEcommerceRequestVariantsItemPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request_variants_item_price")
      autoload :UpsertStoreProductEcommerceRequestVariantsItem, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_ecommerce_request_variants_item")
      autoload :UpdateStoreProductEcommerceRequestID, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_ecommerce_request_id")
      autoload :UpdateStoreProductEcommerceRequestImagesItemVariantIDsItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_ecommerce_request_images_item_variant_ids_item")
      autoload :UpdateStoreProductEcommerceRequestImagesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_ecommerce_request_images_item")
      autoload :UpdateStoreProductEcommerceRequestVariantsItemPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_ecommerce_request_variants_item_price")
      autoload :UpdateStoreProductEcommerceRequestVariantsItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_ecommerce_request_variants_item")
      autoload :ListStoreProductImagesEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_images_ecommerce_response_links_item_method")
      autoload :ListStoreProductImagesEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_images_ecommerce_response_links_item")
      autoload :ListStoreProductImagesEcommerceResponseImagesItemLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_images_ecommerce_response_images_item_links_item_method")
      autoload :ListStoreProductImagesEcommerceResponseImagesItemLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_images_ecommerce_response_images_item_links_item")
      autoload :ListStoreProductImagesEcommerceResponseImagesItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_images_ecommerce_response_images_item")
      autoload :ListStoreProductImagesEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_images_ecommerce_response")
      autoload :CreateStoreProductImageEcommerceRequestVariantIDsItem, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_product_image_ecommerce_request_variant_ids_item")
      autoload :CreateStoreProductImageEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_product_image_ecommerce_response_links_item_method")
      autoload :CreateStoreProductImageEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_product_image_ecommerce_response_links_item")
      autoload :CreateStoreProductImageEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_product_image_ecommerce_response")
      autoload :GetStoreProductImageEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/get_store_product_image_ecommerce_response_links_item_method")
      autoload :GetStoreProductImageEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/get_store_product_image_ecommerce_response_links_item")
      autoload :GetStoreProductImageEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/get_store_product_image_ecommerce_response")
      autoload :UpdateStoreProductImageEcommerceRequestVariantIDsItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_image_ecommerce_request_variant_ids_item")
      autoload :UpdateStoreProductImageEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_image_ecommerce_response_links_item_method")
      autoload :UpdateStoreProductImageEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_image_ecommerce_response_links_item")
      autoload :UpdateStoreProductImageEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_image_ecommerce_response")
      autoload :ListStoreProductVariantsEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_variants_ecommerce_response_links_item_method")
      autoload :ListStoreProductVariantsEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_variants_ecommerce_response_links_item")
      autoload :ListStoreProductVariantsEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_product_variants_ecommerce_response")
      autoload :CreateStoreProductVariantEcommerceRequestID, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_product_variant_ecommerce_request_id")
      autoload :CreateStoreProductVariantEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_product_variant_ecommerce_request_price")
      autoload :UpsertStoreProductVariantEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/upsert_store_product_variant_ecommerce_request_price")
      autoload :UpdateStoreProductVariantEcommerceRequestPrice, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_product_variant_ecommerce_request_price")
      autoload :ListStorePromoRulesEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_promo_rules_ecommerce_response_links_item_method")
      autoload :ListStorePromoRulesEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_promo_rules_ecommerce_response_links_item")
      autoload :ListStorePromoRulesEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_promo_rules_ecommerce_response")
      autoload :CreateStorePromoRuleEcommerceRequestAmount, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_amount")
      autoload :CreateStorePromoRuleEcommerceRequestEndsAtZero, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_ends_at_zero")
      autoload :CreateStorePromoRuleEcommerceRequestEndsAtOne, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_ends_at_one")
      autoload :CreateStorePromoRuleEcommerceRequestEndsAt, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_ends_at")
      autoload :CreateStorePromoRuleEcommerceRequestStartsAtZero, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_starts_at_zero")
      autoload :CreateStorePromoRuleEcommerceRequestStartsAtOne, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_starts_at_one")
      autoload :CreateStorePromoRuleEcommerceRequestStartsAt, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_starts_at")
      autoload :CreateStorePromoRuleEcommerceRequestTarget, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_target")
      autoload :CreateStorePromoRuleEcommerceRequestType, ::File.join(__dir__, "mailchimp/ecommerce/types/create_store_promo_rule_ecommerce_request_type")
      autoload :UpdateStorePromoRuleEcommerceRequestAmount, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_amount")
      autoload :UpdateStorePromoRuleEcommerceRequestEndsAtZero, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_ends_at_zero")
      autoload :UpdateStorePromoRuleEcommerceRequestEndsAtOne, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_ends_at_one")
      autoload :UpdateStorePromoRuleEcommerceRequestEndsAt, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_ends_at")
      autoload :UpdateStorePromoRuleEcommerceRequestStartsAtZero, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_starts_at_zero")
      autoload :UpdateStorePromoRuleEcommerceRequestStartsAtOne, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_starts_at_one")
      autoload :UpdateStorePromoRuleEcommerceRequestStartsAt, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_starts_at")
      autoload :UpdateStorePromoRuleEcommerceRequestTarget, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_target")
      autoload :UpdateStorePromoRuleEcommerceRequestType, ::File.join(__dir__, "mailchimp/ecommerce/types/update_store_promo_rule_ecommerce_request_type")
      autoload :ListStorePromoRulePromoCodesEcommerceResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_promo_rule_promo_codes_ecommerce_response_links_item_method")
      autoload :ListStorePromoRulePromoCodesEcommerceResponseLinksItem, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_promo_rule_promo_codes_ecommerce_response_links_item")
      autoload :ListStorePromoRulePromoCodesEcommerceResponse, ::File.join(__dir__, "mailchimp/ecommerce/types/list_store_promo_rule_promo_codes_ecommerce_response")
    end
  end

  module FacebookAds
    module Types
      autoload :ListFacebookAdsRequestSortField, ::File.join(__dir__, "mailchimp/facebook_ads/types/list_facebook_ads_request_sort_field")
      autoload :ListFacebookAdsRequestSortDir, ::File.join(__dir__, "mailchimp/facebook_ads/types/list_facebook_ads_request_sort_dir")
      autoload :ListFacebookAdsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/facebook_ads/types/list_facebook_ads_response_links_item_method")
      autoload :ListFacebookAdsResponseLinksItem, ::File.join(__dir__, "mailchimp/facebook_ads/types/list_facebook_ads_response_links_item")
      autoload :ListFacebookAdsResponse, ::File.join(__dir__, "mailchimp/facebook_ads/types/list_facebook_ads_response")
    end
  end

  module FileManager
    module Types
      autoload :ListFileManagerResponseItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/list_file_manager_response_item_method")
      autoload :ListFileManagerResponseItem, ::File.join(__dir__, "mailchimp/file_manager/types/list_file_manager_response_item")
      autoload :ListFilesFileManagerRequestSortField, ::File.join(__dir__, "mailchimp/file_manager/types/list_files_file_manager_request_sort_field")
      autoload :ListFilesFileManagerRequestSortDir, ::File.join(__dir__, "mailchimp/file_manager/types/list_files_file_manager_request_sort_dir")
      autoload :ListFilesFileManagerResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/list_files_file_manager_response_links_item_method")
      autoload :ListFilesFileManagerResponseLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/list_files_file_manager_response_links_item")
      autoload :ListFilesFileManagerResponse, ::File.join(__dir__, "mailchimp/file_manager/types/list_files_file_manager_response")
      autoload :ListFoldersFileManagerResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/list_folders_file_manager_response_links_item_method")
      autoload :ListFoldersFileManagerResponseLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/list_folders_file_manager_response_links_item")
      autoload :ListFoldersFileManagerResponseFoldersItemLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/list_folders_file_manager_response_folders_item_links_item_method")
      autoload :ListFoldersFileManagerResponseFoldersItemLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/list_folders_file_manager_response_folders_item_links_item")
      autoload :ListFoldersFileManagerResponseFoldersItem, ::File.join(__dir__, "mailchimp/file_manager/types/list_folders_file_manager_response_folders_item")
      autoload :ListFoldersFileManagerResponse, ::File.join(__dir__, "mailchimp/file_manager/types/list_folders_file_manager_response")
      autoload :CreateFolderFileManagerResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/create_folder_file_manager_response_links_item_method")
      autoload :CreateFolderFileManagerResponseLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/create_folder_file_manager_response_links_item")
      autoload :CreateFolderFileManagerResponse, ::File.join(__dir__, "mailchimp/file_manager/types/create_folder_file_manager_response")
      autoload :GetFolderFileManagerResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/get_folder_file_manager_response_links_item_method")
      autoload :GetFolderFileManagerResponseLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/get_folder_file_manager_response_links_item")
      autoload :GetFolderFileManagerResponse, ::File.join(__dir__, "mailchimp/file_manager/types/get_folder_file_manager_response")
      autoload :UpdateFolderFileManagerResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/update_folder_file_manager_response_links_item_method")
      autoload :UpdateFolderFileManagerResponseLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/update_folder_file_manager_response_links_item")
      autoload :UpdateFolderFileManagerResponse, ::File.join(__dir__, "mailchimp/file_manager/types/update_folder_file_manager_response")
      autoload :ListFolderFilesFileManagerRequestSortField, ::File.join(__dir__, "mailchimp/file_manager/types/list_folder_files_file_manager_request_sort_field")
      autoload :ListFolderFilesFileManagerRequestSortDir, ::File.join(__dir__, "mailchimp/file_manager/types/list_folder_files_file_manager_request_sort_dir")
      autoload :ListFolderFilesFileManagerResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/file_manager/types/list_folder_files_file_manager_response_links_item_method")
      autoload :ListFolderFilesFileManagerResponseLinksItem, ::File.join(__dir__, "mailchimp/file_manager/types/list_folder_files_file_manager_response_links_item")
      autoload :ListFolderFilesFileManagerResponse, ::File.join(__dir__, "mailchimp/file_manager/types/list_folder_files_file_manager_response")
    end
  end

  module LandingPages
    module Types
      autoload :ListLandingPagesRequestSortDir, ::File.join(__dir__, "mailchimp/landing_pages/types/list_landing_pages_request_sort_dir")
      autoload :ListLandingPagesRequestSortField, ::File.join(__dir__, "mailchimp/landing_pages/types/list_landing_pages_request_sort_field")
      autoload :ListLandingPagesResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/landing_pages/types/list_landing_pages_response_links_item_method")
      autoload :ListLandingPagesResponseLinksItem, ::File.join(__dir__, "mailchimp/landing_pages/types/list_landing_pages_response_links_item")
      autoload :ListLandingPagesResponse, ::File.join(__dir__, "mailchimp/landing_pages/types/list_landing_pages_response")
      autoload :CreateLandingPagesRequestTracking, ::File.join(__dir__, "mailchimp/landing_pages/types/create_landing_pages_request_tracking")
      autoload :CreateLandingPagesRequestType, ::File.join(__dir__, "mailchimp/landing_pages/types/create_landing_pages_request_type")
      autoload :UpdateLandingPagesRequestTracking, ::File.join(__dir__, "mailchimp/landing_pages/types/update_landing_pages_request_tracking")
      autoload :ListContentLandingPagesResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/landing_pages/types/list_content_landing_pages_response_links_item_method")
      autoload :ListContentLandingPagesResponseLinksItem, ::File.join(__dir__, "mailchimp/landing_pages/types/list_content_landing_pages_response_links_item")
      autoload :ListContentLandingPagesResponse, ::File.join(__dir__, "mailchimp/landing_pages/types/list_content_landing_pages_response")
    end
  end

  module Lists
    module Types
      autoload :ListListsRequestSortField, ::File.join(__dir__, "mailchimp/lists/types/list_lists_request_sort_field")
      autoload :ListListsRequestSortDir, ::File.join(__dir__, "mailchimp/lists/types/list_lists_request_sort_dir")
      autoload :ListListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_lists_response_links_item_method")
      autoload :ListListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_lists_response_links_item")
      autoload :ListListsResponseConstraints, ::File.join(__dir__, "mailchimp/lists/types/list_lists_response_constraints")
      autoload :ListListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_lists_response")
      autoload :CreateListsRequestCampaignDefaults, ::File.join(__dir__, "mailchimp/lists/types/create_lists_request_campaign_defaults")
      autoload :CreateListsRequestContact, ::File.join(__dir__, "mailchimp/lists/types/create_lists_request_contact")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItemStatus, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item_status")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItemStatusIfNew, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item_status_if_new")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItemTimestampOptOne, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item_timestamp_opt_one")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItemTimestampOpt, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item_timestamp_opt")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItemTimestampSignupOne, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item_timestamp_signup_one")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItemTimestampSignup, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item_timestamp_signup")
      autoload :BatchSubscribeOrUnsubscribeListsRequestMembersItem, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_request_members_item")
      autoload :BatchSubscribeOrUnsubscribeListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_response_links_item_method")
      autoload :BatchSubscribeOrUnsubscribeListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_response_links_item")
      autoload :BatchSubscribeOrUnsubscribeListsResponseErrorsItemErrorCode, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_response_errors_item_error_code")
      autoload :BatchSubscribeOrUnsubscribeListsResponseErrorsItem, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_response_errors_item")
      autoload :BatchSubscribeOrUnsubscribeListsResponse, ::File.join(__dir__, "mailchimp/lists/types/batch_subscribe_or_unsubscribe_lists_response")
      autoload :UpdateListsRequestCampaignDefaults, ::File.join(__dir__, "mailchimp/lists/types/update_lists_request_campaign_defaults")
      autoload :UpdateListsRequestContact, ::File.join(__dir__, "mailchimp/lists/types/update_lists_request_contact")
      autoload :ListAbuseReportsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_abuse_reports_lists_response_links_item_method")
      autoload :ListAbuseReportsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_abuse_reports_lists_response_links_item")
      autoload :ListAbuseReportsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_abuse_reports_lists_response")
      autoload :ListActivityListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_activity_lists_response_links_item_method")
      autoload :ListActivityListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_activity_lists_response_links_item")
      autoload :ListActivityListsResponseActivityItemLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_activity_lists_response_activity_item_links_item_method")
      autoload :ListActivityListsResponseActivityItemLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_activity_lists_response_activity_item_links_item")
      autoload :ListActivityListsResponseActivityItem, ::File.join(__dir__, "mailchimp/lists/types/list_activity_lists_response_activity_item")
      autoload :ListActivityListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_activity_lists_response")
      autoload :ListClientsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_clients_lists_response_links_item_method")
      autoload :ListClientsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_clients_lists_response_links_item")
      autoload :ListClientsListsResponseClientsItem, ::File.join(__dir__, "mailchimp/lists/types/list_clients_lists_response_clients_item")
      autoload :ListClientsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_clients_lists_response")
      autoload :ListGrowthHistoryListsRequestSortField, ::File.join(__dir__, "mailchimp/lists/types/list_growth_history_lists_request_sort_field")
      autoload :ListGrowthHistoryListsRequestSortDir, ::File.join(__dir__, "mailchimp/lists/types/list_growth_history_lists_request_sort_dir")
      autoload :ListGrowthHistoryListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_growth_history_lists_response_links_item_method")
      autoload :ListGrowthHistoryListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_growth_history_lists_response_links_item")
      autoload :ListGrowthHistoryListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_growth_history_lists_response")
      autoload :ListInterestCategoriesListsRequestSortField, ::File.join(__dir__, "mailchimp/lists/types/list_interest_categories_lists_request_sort_field")
      autoload :ListInterestCategoriesListsRequestSortDir, ::File.join(__dir__, "mailchimp/lists/types/list_interest_categories_lists_request_sort_dir")
      autoload :ListInterestCategoriesListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_interest_categories_lists_response_links_item_method")
      autoload :ListInterestCategoriesListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_interest_categories_lists_response_links_item")
      autoload :ListInterestCategoriesListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_interest_categories_lists_response")
      autoload :CreateInterestCategoryListsRequestType, ::File.join(__dir__, "mailchimp/lists/types/create_interest_category_lists_request_type")
      autoload :UpdateInterestCategoryListsRequestType, ::File.join(__dir__, "mailchimp/lists/types/update_interest_category_lists_request_type")
      autoload :ListInterestCategoryInterestsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_interest_category_interests_lists_response_links_item_method")
      autoload :ListInterestCategoryInterestsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_interest_category_interests_lists_response_links_item")
      autoload :ListInterestCategoryInterestsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_interest_category_interests_lists_response")
      autoload :ListLocationsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_locations_lists_response_links_item_method")
      autoload :ListLocationsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_locations_lists_response_links_item")
      autoload :ListLocationsListsResponseLocationsItem, ::File.join(__dir__, "mailchimp/lists/types/list_locations_lists_response_locations_item")
      autoload :ListLocationsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_locations_lists_response")
      autoload :ListMembersListsRequestStatus, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_request_status")
      autoload :ListMembersListsRequestInterestMatch, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_request_interest_match")
      autoload :ListMembersListsRequestSortField, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_request_sort_field")
      autoload :ListMembersListsRequestSortDir, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_request_sort_dir")
      autoload :ListMembersListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_response_links_item_method")
      autoload :ListMembersListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_response_links_item")
      autoload :ListMembersListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_members_lists_response")
      autoload :CreateMemberListsRequestLocationLatitude, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_location_latitude")
      autoload :CreateMemberListsRequestLocationLongitude, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_location_longitude")
      autoload :CreateMemberListsRequestLocation, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_location")
      autoload :CreateMemberListsRequestMarketingPermissionsItem, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_marketing_permissions_item")
      autoload :CreateMemberListsRequestMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_merge_fields_value_addr1")
      autoload :CreateMemberListsRequestMergeFieldsValue, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_merge_fields_value")
      autoload :CreateMemberListsRequestStatus, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_status")
      autoload :CreateMemberListsRequestTimestampOptOne, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_timestamp_opt_one")
      autoload :CreateMemberListsRequestTimestampOpt, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_timestamp_opt")
      autoload :CreateMemberListsRequestTimestampSignupOne, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_timestamp_signup_one")
      autoload :CreateMemberListsRequestTimestampSignup, ::File.join(__dir__, "mailchimp/lists/types/create_member_lists_request_timestamp_signup")
      autoload :UpsertMemberListsRequestLocationLatitude, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_location_latitude")
      autoload :UpsertMemberListsRequestLocationLongitude, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_location_longitude")
      autoload :UpsertMemberListsRequestLocation, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_location")
      autoload :UpsertMemberListsRequestMarketingPermissionsItem, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_marketing_permissions_item")
      autoload :UpsertMemberListsRequestMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_merge_fields_value_addr1")
      autoload :UpsertMemberListsRequestMergeFieldsValue, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_merge_fields_value")
      autoload :UpsertMemberListsRequestStatus, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_status")
      autoload :UpsertMemberListsRequestStatusIfNew, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_status_if_new")
      autoload :UpsertMemberListsRequestTimestampOptOne, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_timestamp_opt_one")
      autoload :UpsertMemberListsRequestTimestampOpt, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_timestamp_opt")
      autoload :UpsertMemberListsRequestTimestampSignupOne, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_timestamp_signup_one")
      autoload :UpsertMemberListsRequestTimestampSignup, ::File.join(__dir__, "mailchimp/lists/types/upsert_member_lists_request_timestamp_signup")
      autoload :UpdateMemberListsRequestLocationLatitude, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_location_latitude")
      autoload :UpdateMemberListsRequestLocationLongitude, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_location_longitude")
      autoload :UpdateMemberListsRequestLocation, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_location")
      autoload :UpdateMemberListsRequestMarketingPermissionsItem, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_marketing_permissions_item")
      autoload :UpdateMemberListsRequestMergeFieldsValueAddr1, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_merge_fields_value_addr1")
      autoload :UpdateMemberListsRequestMergeFieldsValue, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_merge_fields_value")
      autoload :UpdateMemberListsRequestStatus, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_status")
      autoload :UpdateMemberListsRequestTimestampOptOne, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_timestamp_opt_one")
      autoload :UpdateMemberListsRequestTimestampOpt, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_timestamp_opt")
      autoload :UpdateMemberListsRequestTimestampSignupOne, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_timestamp_signup_one")
      autoload :UpdateMemberListsRequestTimestampSignup, ::File.join(__dir__, "mailchimp/lists/types/update_member_lists_request_timestamp_signup")
      autoload :ListMemberActivityListsRequestActionItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_lists_request_action_item")
      autoload :ListMemberActivityListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_lists_response_links_item_method")
      autoload :ListMemberActivityListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_lists_response_links_item")
      autoload :ListMemberActivityListsResponseActivityItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_lists_response_activity_item")
      autoload :ListMemberActivityListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_lists_response")
      autoload :ListMemberActivityFeedListsRequestActivityFiltersItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_feed_lists_request_activity_filters_item")
      autoload :ListMemberActivityFeedListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_feed_lists_response_links_item_method")
      autoload :ListMemberActivityFeedListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_feed_lists_response_links_item")
      autoload :ListMemberActivityFeedListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_member_activity_feed_lists_response")
      autoload :ListMemberEventsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_member_events_lists_response_links_item_method")
      autoload :ListMemberEventsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_events_lists_response_links_item")
      autoload :ListMemberEventsListsResponseEventsItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_events_lists_response_events_item")
      autoload :ListMemberEventsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_member_events_lists_response")
      autoload :ListMemberGoalsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_member_goals_lists_response_links_item_method")
      autoload :ListMemberGoalsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_goals_lists_response_links_item")
      autoload :ListMemberGoalsListsResponseGoalsItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_goals_lists_response_goals_item")
      autoload :ListMemberGoalsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_member_goals_lists_response")
      autoload :ListMemberNotesListsRequestSortField, ::File.join(__dir__, "mailchimp/lists/types/list_member_notes_lists_request_sort_field")
      autoload :ListMemberNotesListsRequestSortDir, ::File.join(__dir__, "mailchimp/lists/types/list_member_notes_lists_request_sort_dir")
      autoload :ListMemberNotesListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_member_notes_lists_response_links_item_method")
      autoload :ListMemberNotesListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_notes_lists_response_links_item")
      autoload :ListMemberNotesListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_member_notes_lists_response")
      autoload :ListMemberTagsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_member_tags_lists_response_links_item_method")
      autoload :ListMemberTagsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_tags_lists_response_links_item")
      autoload :ListMemberTagsListsResponseTagsItem, ::File.join(__dir__, "mailchimp/lists/types/list_member_tags_lists_response_tags_item")
      autoload :ListMemberTagsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_member_tags_lists_response")
      autoload :CreateMemberTagListsRequestTagsItemStatus, ::File.join(__dir__, "mailchimp/lists/types/create_member_tag_lists_request_tags_item_status")
      autoload :CreateMemberTagListsRequestTagsItem, ::File.join(__dir__, "mailchimp/lists/types/create_member_tag_lists_request_tags_item")
      autoload :ListMergeFieldsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_merge_fields_lists_response_links_item_method")
      autoload :ListMergeFieldsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_merge_fields_lists_response_links_item")
      autoload :ListMergeFieldsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_merge_fields_lists_response")
      autoload :CreateMergeFieldListsRequestOptions, ::File.join(__dir__, "mailchimp/lists/types/create_merge_field_lists_request_options")
      autoload :CreateMergeFieldListsRequestType, ::File.join(__dir__, "mailchimp/lists/types/create_merge_field_lists_request_type")
      autoload :UpdateMergeFieldListsRequestOptions, ::File.join(__dir__, "mailchimp/lists/types/update_merge_field_lists_request_options")
      autoload :ListSegmentsListsRequestExcludeType, ::File.join(__dir__, "mailchimp/lists/types/list_segments_lists_request_exclude_type")
      autoload :ListSegmentsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_segments_lists_response_links_item_method")
      autoload :ListSegmentsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_segments_lists_response_links_item")
      autoload :ListSegmentsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_segments_lists_response")
      autoload :CreateSegmentListsRequestOptionsMatch, ::File.join(__dir__, "mailchimp/lists/types/create_segment_lists_request_options_match")
      autoload :CreateSegmentListsRequestOptions, ::File.join(__dir__, "mailchimp/lists/types/create_segment_lists_request_options")
      autoload :BatchAddOrRemoveMembersListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/batch_add_or_remove_members_lists_response_links_item_method")
      autoload :BatchAddOrRemoveMembersListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/batch_add_or_remove_members_lists_response_links_item")
      autoload :BatchAddOrRemoveMembersListsResponseErrorsItem, ::File.join(__dir__, "mailchimp/lists/types/batch_add_or_remove_members_lists_response_errors_item")
      autoload :BatchAddOrRemoveMembersListsResponse, ::File.join(__dir__, "mailchimp/lists/types/batch_add_or_remove_members_lists_response")
      autoload :UpdateSegmentListsRequestOptionsMatch, ::File.join(__dir__, "mailchimp/lists/types/update_segment_lists_request_options_match")
      autoload :UpdateSegmentListsRequestOptions, ::File.join(__dir__, "mailchimp/lists/types/update_segment_lists_request_options")
      autoload :ListSegmentMembersListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_segment_members_lists_response_links_item_method")
      autoload :ListSegmentMembersListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_segment_members_lists_response_links_item")
      autoload :ListSegmentMembersListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_segment_members_lists_response")
      autoload :ListSignupFormsListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_signup_forms_lists_response_links_item_method")
      autoload :ListSignupFormsListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_signup_forms_lists_response_links_item")
      autoload :ListSignupFormsListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_signup_forms_lists_response")
      autoload :CreateSignupFormListsRequestContentsItemSection, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_contents_item_section")
      autoload :CreateSignupFormListsRequestContentsItem, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_contents_item")
      autoload :CreateSignupFormListsRequestHeaderImageAlign, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_header_image_align")
      autoload :CreateSignupFormListsRequestHeaderImageBorderStyle, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_header_image_border_style")
      autoload :CreateSignupFormListsRequestHeaderImageTarget, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_header_image_target")
      autoload :CreateSignupFormListsRequestHeader, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_header")
      autoload :CreateSignupFormListsRequestStylesItemOptionsItem, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_styles_item_options_item")
      autoload :CreateSignupFormListsRequestStylesItemSelector, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_styles_item_selector")
      autoload :CreateSignupFormListsRequestStylesItem, ::File.join(__dir__, "mailchimp/lists/types/create_signup_form_lists_request_styles_item")
      autoload :ListTagSearchListsResponseTagsItem, ::File.join(__dir__, "mailchimp/lists/types/list_tag_search_lists_response_tags_item")
      autoload :ListTagSearchListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_tag_search_lists_response")
      autoload :ListWebhooksListsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/lists/types/list_webhooks_lists_response_links_item_method")
      autoload :ListWebhooksListsResponseLinksItem, ::File.join(__dir__, "mailchimp/lists/types/list_webhooks_lists_response_links_item")
      autoload :ListWebhooksListsResponse, ::File.join(__dir__, "mailchimp/lists/types/list_webhooks_lists_response")
      autoload :CreateWebhookListsResponse, ::File.join(__dir__, "mailchimp/lists/types/create_webhook_lists_response")
    end
  end

  module Ping
    module Types
      autoload :ListPingResponse, ::File.join(__dir__, "mailchimp/ping/types/list_ping_response")
    end
  end

  module Reporting
    module Types
      autoload :ListReportingResponseItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_reporting_response_item_method")
      autoload :ListReportingResponseItem, ::File.join(__dir__, "mailchimp/reporting/types/list_reporting_response_item")
      autoload :ListFacebookAdsReportingRequestSortField, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ads_reporting_request_sort_field")
      autoload :ListFacebookAdsReportingRequestSortDir, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ads_reporting_request_sort_dir")
      autoload :ListFacebookAdsReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ads_reporting_response_links_item_method")
      autoload :ListFacebookAdsReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ads_reporting_response_links_item")
      autoload :ListFacebookAdsReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ads_reporting_response")
      autoload :ListFacebookAdEcommerceProductActivityReportingRequestSortField, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ad_ecommerce_product_activity_reporting_request_sort_field")
      autoload :ListFacebookAdEcommerceProductActivityReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ad_ecommerce_product_activity_reporting_response_links_item_method")
      autoload :ListFacebookAdEcommerceProductActivityReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ad_ecommerce_product_activity_reporting_response_links_item")
      autoload :ListFacebookAdEcommerceProductActivityReportingResponseProductsItem, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ad_ecommerce_product_activity_reporting_response_products_item")
      autoload :ListFacebookAdEcommerceProductActivityReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_facebook_ad_ecommerce_product_activity_reporting_response")
      autoload :ListLandingPagesReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_landing_pages_reporting_response_links_item_method")
      autoload :ListLandingPagesReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_landing_pages_reporting_response_links_item")
      autoload :ListLandingPagesReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_landing_pages_reporting_response")
      autoload :ListSurveysReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_surveys_reporting_response_links_item_method")
      autoload :ListSurveysReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_surveys_reporting_response_links_item")
      autoload :ListSurveysReportingResponseSurveysItemStatus, ::File.join(__dir__, "mailchimp/reporting/types/list_surveys_reporting_response_surveys_item_status")
      autoload :ListSurveysReportingResponseSurveysItem, ::File.join(__dir__, "mailchimp/reporting/types/list_surveys_reporting_response_surveys_item")
      autoload :ListSurveysReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_surveys_reporting_response")
      autoload :GetSurveyReportingResponseStatus, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_reporting_response_status")
      autoload :GetSurveyReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_reporting_response")
      autoload :ListSurveyQuestionsReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_questions_reporting_response_links_item_method")
      autoload :ListSurveyQuestionsReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_questions_reporting_response_links_item")
      autoload :ListSurveyQuestionsReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_questions_reporting_response")
      autoload :ListSurveyQuestionAnswersReportingRequestRespondentFamiliarityIs, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_request_respondent_familiarity_is")
      autoload :ListSurveyQuestionAnswersReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_response_links_item_method")
      autoload :ListSurveyQuestionAnswersReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_response_links_item")
      autoload :ListSurveyQuestionAnswersReportingResponseAnswersItemContactStatus, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_response_answers_item_contact_status")
      autoload :ListSurveyQuestionAnswersReportingResponseAnswersItemContact, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_response_answers_item_contact")
      autoload :ListSurveyQuestionAnswersReportingResponseAnswersItem, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_response_answers_item")
      autoload :ListSurveyQuestionAnswersReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_question_answers_reporting_response")
      autoload :ListSurveyResponsesReportingRequestRespondentFamiliarityIs, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_request_respondent_familiarity_is")
      autoload :ListSurveyResponsesReportingResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_response_links_item_method")
      autoload :ListSurveyResponsesReportingResponseLinksItem, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_response_links_item")
      autoload :ListSurveyResponsesReportingResponseResponsesItemContactStatus, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_response_responses_item_contact_status")
      autoload :ListSurveyResponsesReportingResponseResponsesItemContact, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_response_responses_item_contact")
      autoload :ListSurveyResponsesReportingResponseResponsesItem, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_response_responses_item")
      autoload :ListSurveyResponsesReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/list_survey_responses_reporting_response")
      autoload :GetSurveyResponsReportingResponseContactStatus, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_respons_reporting_response_contact_status")
      autoload :GetSurveyResponsReportingResponseContact, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_respons_reporting_response_contact")
      autoload :GetSurveyResponsReportingResponseResultsItemQuestionType, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_respons_reporting_response_results_item_question_type")
      autoload :GetSurveyResponsReportingResponseResultsItem, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_respons_reporting_response_results_item")
      autoload :GetSurveyResponsReportingResponse, ::File.join(__dir__, "mailchimp/reporting/types/get_survey_respons_reporting_response")
    end
  end

  module Reports
    module Types
      autoload :ListReportsRequestType, ::File.join(__dir__, "mailchimp/reports/types/list_reports_request_type")
      autoload :ListReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_reports_response_links_item_method")
      autoload :ListReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_reports_response_links_item")
      autoload :ListReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_reports_response")
      autoload :ListAbuseReportsReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_abuse_reports_reports_response_links_item_method")
      autoload :ListAbuseReportsReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_abuse_reports_reports_response_links_item")
      autoload :ListAbuseReportsReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_abuse_reports_reports_response")
      autoload :ListAdviceReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response_links_item_method")
      autoload :ListAdviceReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response_links_item")
      autoload :ListAdviceReportsResponseAdviceItemLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response_advice_item_links_item_method")
      autoload :ListAdviceReportsResponseAdviceItemLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response_advice_item_links_item")
      autoload :ListAdviceReportsResponseAdviceItemType, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response_advice_item_type")
      autoload :ListAdviceReportsResponseAdviceItem, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response_advice_item")
      autoload :ListAdviceReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_advice_reports_response")
      autoload :ListClickDetailsReportsRequestSortField, ::File.join(__dir__, "mailchimp/reports/types/list_click_details_reports_request_sort_field")
      autoload :ListClickDetailsReportsRequestSortDir, ::File.join(__dir__, "mailchimp/reports/types/list_click_details_reports_request_sort_dir")
      autoload :ListClickDetailsReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_click_details_reports_response_links_item_method")
      autoload :ListClickDetailsReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_click_details_reports_response_links_item")
      autoload :ListClickDetailsReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_click_details_reports_response")
      autoload :ListClickDetailMembersReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_click_detail_members_reports_response_links_item_method")
      autoload :ListClickDetailMembersReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_click_detail_members_reports_response_links_item")
      autoload :ListClickDetailMembersReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_click_detail_members_reports_response")
      autoload :ListDomainPerformanceReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_domain_performance_reports_response_links_item_method")
      autoload :ListDomainPerformanceReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_domain_performance_reports_response_links_item")
      autoload :ListDomainPerformanceReportsResponseDomainsItem, ::File.join(__dir__, "mailchimp/reports/types/list_domain_performance_reports_response_domains_item")
      autoload :ListDomainPerformanceReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_domain_performance_reports_response")
      autoload :ListEcommerceProductActivityReportsRequestSortField, ::File.join(__dir__, "mailchimp/reports/types/list_ecommerce_product_activity_reports_request_sort_field")
      autoload :ListEcommerceProductActivityReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_ecommerce_product_activity_reports_response_links_item_method")
      autoload :ListEcommerceProductActivityReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_ecommerce_product_activity_reports_response_links_item")
      autoload :ListEcommerceProductActivityReportsResponseProductsItem, ::File.join(__dir__, "mailchimp/reports/types/list_ecommerce_product_activity_reports_response_products_item")
      autoload :ListEcommerceProductActivityReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_ecommerce_product_activity_reports_response")
      autoload :ListEepurlReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_links_item_method")
      autoload :ListEepurlReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_links_item")
      autoload :ListEepurlReportsResponseClicksLocationsItem, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_clicks_locations_item")
      autoload :ListEepurlReportsResponseClicks, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_clicks")
      autoload :ListEepurlReportsResponseReferrersItem, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_referrers_item")
      autoload :ListEepurlReportsResponseTwitterStatusesItem, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_twitter_statuses_item")
      autoload :ListEepurlReportsResponseTwitter, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response_twitter")
      autoload :ListEepurlReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_eepurl_reports_response")
      autoload :ListEmailActivityReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_email_activity_reports_response_links_item_method")
      autoload :ListEmailActivityReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_email_activity_reports_response_links_item")
      autoload :ListEmailActivityReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_email_activity_reports_response")
      autoload :ListLocationsReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_locations_reports_response_links_item_method")
      autoload :ListLocationsReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_locations_reports_response_links_item")
      autoload :ListLocationsReportsResponseLocationsItem, ::File.join(__dir__, "mailchimp/reports/types/list_locations_reports_response_locations_item")
      autoload :ListLocationsReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_locations_reports_response")
      autoload :ListOpenDetailsReportsRequestSortField, ::File.join(__dir__, "mailchimp/reports/types/list_open_details_reports_request_sort_field")
      autoload :ListOpenDetailsReportsRequestSortDir, ::File.join(__dir__, "mailchimp/reports/types/list_open_details_reports_request_sort_dir")
      autoload :ListOpenDetailsReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_open_details_reports_response_links_item_method")
      autoload :ListOpenDetailsReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_open_details_reports_response_links_item")
      autoload :ListOpenDetailsReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_open_details_reports_response")
      autoload :ListSentToReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_sent_to_reports_response_links_item_method")
      autoload :ListSentToReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_sent_to_reports_response_links_item")
      autoload :ListSentToReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_sent_to_reports_response")
      autoload :ListSubReportsReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_sub_reports_reports_response_links_item_method")
      autoload :ListSubReportsReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_sub_reports_reports_response_links_item")
      autoload :ListSubReportsReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_sub_reports_reports_response")
      autoload :ListUnsubscribedReportsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/reports/types/list_unsubscribed_reports_response_links_item_method")
      autoload :ListUnsubscribedReportsResponseLinksItem, ::File.join(__dir__, "mailchimp/reports/types/list_unsubscribed_reports_response_links_item")
      autoload :ListUnsubscribedReportsResponse, ::File.join(__dir__, "mailchimp/reports/types/list_unsubscribed_reports_response")
    end
  end

  module SearchCampaigns
    module Types
      autoload :ListSearchCampaignsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/search_campaigns/types/list_search_campaigns_response_links_item_method")
      autoload :ListSearchCampaignsResponseLinksItem, ::File.join(__dir__, "mailchimp/search_campaigns/types/list_search_campaigns_response_links_item")
      autoload :ListSearchCampaignsResponseResultsItem, ::File.join(__dir__, "mailchimp/search_campaigns/types/list_search_campaigns_response_results_item")
      autoload :ListSearchCampaignsResponse, ::File.join(__dir__, "mailchimp/search_campaigns/types/list_search_campaigns_response")
    end
  end

  module SmsCampaigns
    module Types
      autoload :ListSmsCampaignsResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/sms_campaigns/types/list_sms_campaigns_response_links_item_method")
      autoload :ListSmsCampaignsResponseLinksItem, ::File.join(__dir__, "mailchimp/sms_campaigns/types/list_sms_campaigns_response_links_item")
      autoload :ListSmsCampaignsResponse, ::File.join(__dir__, "mailchimp/sms_campaigns/types/list_sms_campaigns_response")
      autoload :UpsertContentSmsCampaignsRequestMediaItem, ::File.join(__dir__, "mailchimp/sms_campaigns/types/upsert_content_sms_campaigns_request_media_item")
    end
  end

  module SearchMembers
    module Types
      autoload :ListSearchMembersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/search_members/types/list_search_members_response_links_item_method")
      autoload :ListSearchMembersResponseLinksItem, ::File.join(__dir__, "mailchimp/search_members/types/list_search_members_response_links_item")
      autoload :ListSearchMembersResponseExactMatches, ::File.join(__dir__, "mailchimp/search_members/types/list_search_members_response_exact_matches")
      autoload :ListSearchMembersResponseFullSearch, ::File.join(__dir__, "mailchimp/search_members/types/list_search_members_response_full_search")
      autoload :ListSearchMembersResponse, ::File.join(__dir__, "mailchimp/search_members/types/list_search_members_response")
    end
  end

  module TemplateFolders
    module Types
      autoload :ListTemplateFoldersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/template_folders/types/list_template_folders_response_links_item_method")
      autoload :ListTemplateFoldersResponseLinksItem, ::File.join(__dir__, "mailchimp/template_folders/types/list_template_folders_response_links_item")
      autoload :ListTemplateFoldersResponseFoldersItemLinksItemMethod, ::File.join(__dir__, "mailchimp/template_folders/types/list_template_folders_response_folders_item_links_item_method")
      autoload :ListTemplateFoldersResponseFoldersItemLinksItem, ::File.join(__dir__, "mailchimp/template_folders/types/list_template_folders_response_folders_item_links_item")
      autoload :ListTemplateFoldersResponseFoldersItem, ::File.join(__dir__, "mailchimp/template_folders/types/list_template_folders_response_folders_item")
      autoload :ListTemplateFoldersResponse, ::File.join(__dir__, "mailchimp/template_folders/types/list_template_folders_response")
      autoload :CreateTemplateFoldersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/template_folders/types/create_template_folders_response_links_item_method")
      autoload :CreateTemplateFoldersResponseLinksItem, ::File.join(__dir__, "mailchimp/template_folders/types/create_template_folders_response_links_item")
      autoload :CreateTemplateFoldersResponse, ::File.join(__dir__, "mailchimp/template_folders/types/create_template_folders_response")
      autoload :GetTemplateFoldersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/template_folders/types/get_template_folders_response_links_item_method")
      autoload :GetTemplateFoldersResponseLinksItem, ::File.join(__dir__, "mailchimp/template_folders/types/get_template_folders_response_links_item")
      autoload :GetTemplateFoldersResponse, ::File.join(__dir__, "mailchimp/template_folders/types/get_template_folders_response")
      autoload :UpdateTemplateFoldersResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/template_folders/types/update_template_folders_response_links_item_method")
      autoload :UpdateTemplateFoldersResponseLinksItem, ::File.join(__dir__, "mailchimp/template_folders/types/update_template_folders_response_links_item")
      autoload :UpdateTemplateFoldersResponse, ::File.join(__dir__, "mailchimp/template_folders/types/update_template_folders_response")
    end
  end

  module Templates
    module Types
      autoload :ListTemplatesRequestSortField, ::File.join(__dir__, "mailchimp/templates/types/list_templates_request_sort_field")
      autoload :ListTemplatesRequestContentType, ::File.join(__dir__, "mailchimp/templates/types/list_templates_request_content_type")
      autoload :ListTemplatesRequestSortDir, ::File.join(__dir__, "mailchimp/templates/types/list_templates_request_sort_dir")
      autoload :ListTemplatesResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/templates/types/list_templates_response_links_item_method")
      autoload :ListTemplatesResponseLinksItem, ::File.join(__dir__, "mailchimp/templates/types/list_templates_response_links_item")
      autoload :ListTemplatesResponse, ::File.join(__dir__, "mailchimp/templates/types/list_templates_response")
      autoload :ListDefaultContentTemplatesResponseLinksItemMethod, ::File.join(__dir__, "mailchimp/templates/types/list_default_content_templates_response_links_item_method")
      autoload :ListDefaultContentTemplatesResponseLinksItem, ::File.join(__dir__, "mailchimp/templates/types/list_default_content_templates_response_links_item")
      autoload :ListDefaultContentTemplatesResponse, ::File.join(__dir__, "mailchimp/templates/types/list_default_content_templates_response")
    end
  end

  module VerifiedDomains
    module Types
      autoload :ListVerifiedDomainsResponseDomainsItemStatus, ::File.join(__dir__, "mailchimp/verified_domains/types/list_verified_domains_response_domains_item_status")
      autoload :ListVerifiedDomainsResponseDomainsItem, ::File.join(__dir__, "mailchimp/verified_domains/types/list_verified_domains_response_domains_item")
      autoload :ListVerifiedDomainsResponse, ::File.join(__dir__, "mailchimp/verified_domains/types/list_verified_domains_response")
      autoload :CreateVerifiedDomainsResponseStatus, ::File.join(__dir__, "mailchimp/verified_domains/types/create_verified_domains_response_status")
      autoload :CreateVerifiedDomainsResponse, ::File.join(__dir__, "mailchimp/verified_domains/types/create_verified_domains_response")
      autoload :GetVerifiedDomainsResponseStatus, ::File.join(__dir__, "mailchimp/verified_domains/types/get_verified_domains_response_status")
      autoload :GetVerifiedDomainsResponse, ::File.join(__dir__, "mailchimp/verified_domains/types/get_verified_domains_response")
      autoload :CreateActionVerifyVerifiedDomainsResponseStatus, ::File.join(__dir__, "mailchimp/verified_domains/types/create_action_verify_verified_domains_response_status")
      autoload :CreateActionVerifyVerifiedDomainsResponse, ::File.join(__dir__, "mailchimp/verified_domains/types/create_action_verify_verified_domains_response")
    end
  end
end
