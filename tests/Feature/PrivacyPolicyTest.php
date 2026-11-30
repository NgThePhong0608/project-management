<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class PrivacyPolicyTest extends TestCase
{
    use RefreshDatabase;

    public function test_guest_can_view_privacy_policy_page(): void
    {
        $response = $this->get(route('privacy.policy'));

        $response->assertOk();
        $response->assertInertia(fn ($page) => $page->component('PrivacyPolicy'));
    }

    public function test_authenticated_user_can_view_privacy_policy_page(): void
    {
        $user = User::factory()->create();

        $response = $this->actingAs($user)->get(route('privacy.policy'));

        $response->assertOk();
        $response->assertInertia(fn ($page) => $page->component('PrivacyPolicy'));
    }
}
