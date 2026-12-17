Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540459;
	b=Jgj2gbve1j2ACGJUdjA6delPqZpKjX1FA9tKiyVlHi0X3b6xPmkdL2ao0m9izGKdhKno
	 8ScLAj/vXYaZjU2cYe8uFTAXWN/HBtaNwLWrw6IeXXn9Y1BlOcivt1XoxC+iZzUO/ljrO
	 xlu7X/qQ/i4PRKvSoIf38q2Ahbt6yK8+vgd6ctgO9rixB9/n3u3lamcyCo7EnYwVhz0mJ
	 bRQSIweip2wdgP6IVRbSm8PQqWTwTCiBxMW4McQJ1tTd7xyxbu8XnY6Fckg5wOwyZA4TX
	 urYJB/cx+4Sy8Hi1pcEEX+M9U82lqewZWcQ+DLvG2v75TUqFEkB3bgGXaOGpq7TW/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540459;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AQgbOpIkTjUW2d4WvT2S4ant/pYJyS7r4paa0u4/rbo=;
	b=at1hDx7DG4k4YU9pGFlOQt/UPssnGnJKWDJ9c+Ie5Tc8xqt4Uy6nWbkvzK/48HuLYa5g
	 0NjSyYabd5S12u6fKMYeP3ppjEh6AC4B02/VjmgLfjpkoIls0Oqs2gEa4S/QWp+4P4pSC
	 MGf/v3mY3B+QSSFhAIalr9H6G/SItSxEsEqTTI7FaqrQ6zkpDsGqSU7Cv/T0gZ023dXaX
	 xBvvkqLCUlkoPTPFudH4fc2m2wWfp9yHdFAxNyYICcWPyfqlY4/Z0YgwMETKNdWx4pISo
	 uQBcw2410UsfJTcg4GKXPsKvfsYRbFJ1mKSyySMX8nrAPRQkaX21LKinLsPMCbRDqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyvePhs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08894606A68B;
	Thu, 17 Dec 2026 20:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyvePhs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8971F000D9;
	Thu, 17 Dec 2026 20:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540458;
	bh=AQgbOpIkTjUW2d4WvT2S4ant/pYJyS7r4paa0u4/rbo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lyvePhs15Iwu+aEYIPZksWNa+fmcd6uMrIdqdvjyeopXj7eKtjixSGaQF+YUfatU7
	 uFxhzkZeSBvtuZsjNFbz5A+KGqUlLcJDXnVoTrqk1ZGX79m/f7OLCCgGU2286ElmHq
	 HaEb/3vZVJJTkIl+QewPExQ2ARenB0aIu4hlH/cKpUnR302XF07EQKSqvinFkvI2Lv
	 P0hFnYIBwARqCaNRH6maMHt3b3ZgNnqFQU/VhtLLVACGBLnAv3vcogqeiZjy5jpFMo
	 8NwZpf5ivCM4bIhkmIkerEY/8k5muPTuJ8qDaRPsvgA0m+w+jyTqeVOnaknFWozser
	 6akriQNOJ+yzA==
Subject:
 Re: [PATCH net-next v7 06/10] enic: validate V2 VF configuration replies
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:37 +0000
Message-ID: <179754045769.3147.10764678836344556173@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-6-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-6-242d103cf9dc@cisco.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] enic_mbox_vf_reply_claim() in
  drivers/net/ethernet/cisco/enic/enic_mbox.c takes…
- [Low] Concern: at this commit, ENIC_MBOX_MAX goes from 8 to 16.
- [Low] Concern: enic_mbox_vf_set_pkt_filter() always adds
  CMD_PFILTER_DIRECTED to `required`.
- [Low] Concern: enic_mbox_vf_set_pkt_filter() and
  enic_mbox_vf_add_del_mac() look like replacements for the atomic-safe…

--

enic: validate V2 VF configuration replies

This adds the VF side of the V2 mailbox operations for adding and deleting
MAC filters and for setting the packet filter. It also adds the
administrative MAC protocol definitions. Before signaling completion, the
reply handlers now check framing, echoed request fields and result
counts. If a reply is malformed or the PF reports that the VF registration
was lost, the VF is forced to reconnect.

Link: https://lore.kernel.org/r/179648809576.3146.12133041257712035106@kernel.org

> diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.c b/drivers/net/ethernet/cisco/enic/enic_mbox.c
> index 3579d2980a246..117f8798f988f 100644
> --- a/drivers/net/ethernet/cisco/enic/enic_mbox.c
> +++ b/drivers/net/ethernet/cisco/enic/enic_mbox.c

[ ... ]

> @@ -397,6 +398,82 @@ static void enic_mbox_vf_request_finish(struct enic *enic)
>  	mutex_unlock(&enic->vf_mbox_request_lock);
>  }
>  
> +/* Return with mbox_state_lock held when this handler owns the reply. */
> +static bool enic_mbox_vf_reply_claim(struct enic *enic, u8 reply_type,
> +				     u64 msg_num, u8 *expected)
> +{
> +	spin_lock_bh(&enic->mbox_state_lock);
> +	*expected = enic->mbox_expected_reply;
> +	if (*expected == reply_type &&
> +	    enic->mbox_expected_msg_num == msg_num)
> +		return true;
> +	spin_unlock_bh(&enic->mbox_state_lock);
> +
> +	return false;
> +}

[ ... ]

> +static void enic_mbox_vf_reply_complete(struct enic *enic)
> +{
> +	lockdep_assert_held(&enic->mbox_state_lock);
> +	enic->mbox_expected_reply = 0;
> +	enic->mbox_expected_msg_num = 0;

[ ... ]

> +	complete(&enic->mbox_comp);
> +	spin_unlock_bh(&enic->mbox_state_lock);
> +}

[Severity: Low]
On a match, enic_mbox_vf_reply_claim() returns true with mbox_state_lock
still held from spin_lock_bh(). enic_mbox_vf_reply_complete() then releases
a lock it never took. Neither helper has a __cond_acquires(), __acquires()
or __releases() annotation.

Will sparse (make C=1) report context imbalances for both helpers?

This split lock/unlock is now used in enic_mbox_vf_handle_reply(),
enic_mbox_vf_handle_add_del_mac_reply(),
enic_mbox_vf_handle_set_pkt_filter_reply() and
enic_mbox_vf_malformed_msg(). Each of them must leave the claimed region
only through enic_mbox_vf_reply_complete().

Today every caller reaches the unlock. However, the validation loop in
enic_mbox_vf_handle_add_del_mac_reply() has several break statements and
status assignments inside the claimed region. A return or goto added there
later would leak a spinlock held with BHs disabled, and the build would not
catch it.

Would annotating these helpers, or keeping the lock and unlock in the same
function, make this easier to keep correct?

[ ... ]

> @@ -700,6 +931,34 @@ static bool enic_mbox_vf_payload_ok(struct enic *enic, u8 msg_type,
>  	return true;
>  }
>  
> +static void enic_mbox_vf_malformed_msg(struct enic *enic, u8 msg_type,
> +				       u64 msg_num)
> +{
> +	u8 expected;
> +
> +	switch (msg_type) {
> +	case ENIC_MBOX_PF_LINK_STATE_NOTIF:
> +	case ENIC_MBOX_PF_SET_ADMIN_MAC_NOTIF:
> +		enic_mbox_vf_require_reconnect(enic);
> +		return;

[Severity: Low]
ENIC_MBOX_MAX goes from 8 to 16, so type 12 now gets past the unknown-type
check in enic_mbox_recv_handler().

At this commit, a malformed ENIC_MBOX_PF_SET_ADMIN_MAC_NOTIF forces
enic_mbox_vf_require_reconnect() here. A well-formed one falls into the
default branch of enic_mbox_vf_process_msg():

	default:
		netdev_dbg(enic->netdev,
			   "MBOX: VF unhandled msg type %u\n",
			   hdr->msg_type);

It is never ACKed, because nothing sends ENIC_MBOX_PF_SET_ADMIN_MAC_ACK
yet.

Is this asymmetry intended for the intermediate state? The next patch in
the series, "enic: manage V2 VF station and administrative MAC", appears to
fix it. It adds the enic_mbox_vf_process_msg() case that calls
enic_mbox_vf_handle_admin_mac() and queues the ACK.

So this matters only for bisection. Only an external PF could trigger it,
since the in-tree V2 PF path is dormant.

[ ... ]

> @@ -900,14 +1192,182 @@ int enic_mbox_vf_unregister(struct enic *enic)

[ ... ]

> +int enic_mbox_vf_add_del_macs(struct enic *enic,
> +			      struct enic_mac_addr *macs, u16 num_macs)
> +{

[ ... ]

> +	req = kzalloc_flex(*req, mac_addr, num_macs);
> +	if (!req)
> +		return -ENOMEM;

[ ... ]

> +	err = enic_mbox_wait_reply(enic, 3000);

[Severity: Low]
enic_mbox_vf_add_del_macs() allocates with GFP_KERNEL, takes
vf_mbox_request_lock and waits up to 3 seconds for the reply.
enic_mbox_vf_set_pkt_filter() does the same apart from the allocation.

These look like mailbox replacements for enic_dev_add_addr() and
enic_dev_packet_filter(), which are called from the atomic
ndo_set_rx_mode path.

Can these helpers be reached from atomic context?

Later patches in the series seem to wire the V2 VF up through
.ndo_set_rx_mode_async = enic_set_vf_rx_mode. netif_rx_mode_run() calls
that after dropping netif_addr_lock_bh, and it starts with might_sleep().
The other callers (enic_open, set_mac_address and enic_vf_admin_mac_work)
run in process context under RTNL.

If that is the intended contract, would a might_sleep() in these helpers
help keep them off the atomic rx_mode path?

[ ... ]

> +int enic_mbox_vf_set_pkt_filter(struct enic *enic, int directed,
> +				int multicast, int broadcast,
> +				int promisc, int allmulti, u16 *applied_flags)
> +{

[ ... ]

> +	if (directed)
> +		flags |= CMD_PFILTER_DIRECTED;

[ ... ]

> +	err = enic_mbox_wait_reply(enic, 3000);
> +	status = READ_ONCE(enic->mbox_reply_status);
> +	if (!err && !status) {
> +		applied = READ_ONCE(enic->mbox_reply_filter_flags);
> +		/* Directed, multicast, and broadcast are not policy-gated.  The PF
> +		 * may only withhold the two broad receive modes, and may add directed
> +		 * reception because it is mandatory for a usable VF.
> +		 */
> +		required = (flags | CMD_PFILTER_DIRECTED) &
> +			   ~(CMD_PFILTER_PROMISCUOUS |
> +			     CMD_PFILTER_ALL_MULTICAST);
> +		if ((applied & ~(flags | CMD_PFILTER_DIRECTED)) ||
> +		    (applied & required) != required) {
> +			netdev_warn(enic->netdev,
> +				    "MBOX: invalid packet filter reply %#x for request %#x\n",
> +				    applied, flags);
> +			enic_mbox_vf_require_reconnect(enic);
> +			status = -EIO;

[Severity: Low]
required always includes CMD_PFILTER_DIRECTED, even when directed == 0.
Suppose the PF honours a directed == 0 request exactly. The reply would
then fail this check, call enic_mbox_vf_require_reconnect() and return
-EIO.

Is the directed argument still needed? The comment above says directed
reception is mandatory for a usable VF.

Later in the series, enic_vf_set_pkt_filter() is the only caller, and it
always passes directed set: enic_rx_mode_to_pkt_filter() starts from
CMD_PFILTER_DIRECTED. So this cannot be triggered today.

Would dropping the parameter, or always setting CMD_PFILTER_DIRECTED in the
request, make the API match the validation?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
