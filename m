Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540463;
	b=QJOsxyZVcGX1u94eg5RQcWSo3uXwq5v+lGvO4bqKctm533pjZeQT/cshD7qyqr8zXctQ
	 mMUON4+F+T7Yq6AeiVeNPkAthu3WmnAfVMbcdK/hLq0Nxqb7/gLMIbIFredOeP+tUO2JU
	 wPZ/YyyzJFjaI2I+wNB/jhQatpaS4xtDjp0v7igG88h0V+QMAXtuyGqG/qkqftr7z4CO8
	 a50sQ9zkKT4u8DqhjIhL33yT2uIS0/yGos5fYv//kXpXYjEKd5SrMfX5k0p93ATeAUsTU
	 RqKM1ouMJVp4DEELeSiHaCVzgb6xo7MrxjbN6Yjs253VGTSDz5fuvdk6qrc62eER75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Zv0bxVshdDjREYb8WAyit1ZcgQdbKW7ZVe47eUh/5E8=;
	b=cWob8XvDZD0LbnPA5CxzvlNiYzlgF9AkL1CV2ZSryVykGs7ftB7Q8wFg5UwzqhcO9GLO
	 XJ2VZFrDMfTTZRyj0v6OdwlPNosmYbHD+NE3DPAhz0e2qrjbV7nnB4dgWCkxqJ0Hc3TMB
	 fCXpgQyY/NjDFBbatovWir4v0ytHz1KlDW69JbBOli8GBYsn3VlrK5lUB+L9hA8Cr15qU
	 2oHspBd1ZEupaYFmHOTfzJHlC58i1bZZS/9MKKEk+Q7OEG+Q9MOxvYhPPKtf83xZKI1bH
	 20k3A/h4w/K9uhowfP3BneNOeDyF8C5gZrVHS7r3nelEV2du/hjZYEH+rou7i4zwRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrSnGPf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5790A606A68E;
	Thu, 17 Dec 2026 20:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrSnGPf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696691F000D9;
	Thu, 17 Dec 2026 20:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540463;
	bh=Zv0bxVshdDjREYb8WAyit1ZcgQdbKW7ZVe47eUh/5E8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jrSnGPf0QD60BziSosaWVNAeXsUY3LQEMBqd4zM1XIXBnwnFSA+d5/RySXcPcA+dX
	 zvRwJDUP77lBWM1wsxopSOqVRt6Xj3cqzxeuPUE7fyPBvGy179Y6LUH6HXYKMEMPb1
	 yWTkAyR/Ki5GKbui3crO/hEVmv6O+2phpFj4XwvyAexskbnz0r1LiKnsrSyL56plKh
	 IvQjvURG1X31fLAYo282PF3JWuZND5Tzh75V1PWy1aG8QYDl/0ubh/MtLgnN0f4rDY
	 7GsSb2BL0MYwKW+knyV7dj6ejc2MDem0UtqHBvYePCIrC7atrgY+NnXuA9pa71CiIZ
	 SCBbKchIPWSCw==
Subject:
 Re: [PATCH net-next v7 10/10] enic: configure V2 VF receive mode over mailbox
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:42 +0000
Message-ID: <179754046200.3147.7245313341584141652@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-10-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-10-242d103cf9dc@cisco.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A permanently rejected secondary address keeps taking an
  exact-filter slot on every update and can push a valid address out of…
- [Medium] When enic_set_vf_rx_mode() needs to enable a new broad mode
  and that request fails, it returns before exact-filter synchronization.
- [Medium] In enic_set_vf_rx_mode(), any error from
  enic_vf_sync_mac_filters() other than -EACCES returns before the final…
- [Low] enic: duplicate broad-mode denial logs in enic_set_vf_rx_mode()

--

enic: configure V2 VF receive mode over mailbox

This adds an asynchronous ndo_set_rx_mode_async callback for V2 VFs. The
callback sends unicast/multicast exact filters and packet-filter flags to
the PF over the mailbox. It orders broad-mode enable and withdrawal around
the exact-filter sync, tracks per-address results from the PF reply, and
replays receive mode after internal reopen.

Link: https://lore.kernel.org/r/179648809991.3146.3389639661633696532@kernel.org

> diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
> index 3ec26f9b1231e..b031301dc8b95 100644
> --- a/drivers/net/ethernet/cisco/enic/enic_main.c
> +++ b/drivers/net/ethernet/cisco/enic/enic_main.c

[ ... ]

> @@ -1669,17 +1671,482 @@ static int enic_set_mac_address(struct net_device *netdev, void *p)

[ ... ]

> +static int enic_vf_collect_mac_ops(struct enic *enic,
> +				   struct netdev_hw_addr_list *list,
> +				   const struct netdev_hw_addr_list *other,
> +				   bool add, unsigned int *projected_uc,
> +				   unsigned int *projected_mc,
> +				   struct enic_mac_addr *macs,
> +				   struct enic_vf_mac_op *ops,
> +				   u16 *num_ops)
> +{

[ ... ]

> +		peer = enic_vf_link_local_peer(other, ha);
> +		if (add) {
> +			if (ha->sync_cnt || !enic_vf_addr_wanted(ha) ||
> +			    *projected >= limit)
> +				continue;

[Severity: Medium]
Can a permanently rejected address keep pushing a valid address out of the
exact-filter table here?

Every ADD collected here increments *projected, whatever the PF later
answers. When the PF returns a PERMANENT_MASK result (OVERFLOW,
NOT_PERMITTED or INVALID), enic_vf_sync_mac_filters() only records:

	if (flags & ENIC_MAC_ADDR_FLAG_PERMANENT_MASK) {
		if (add)
			permanent_add = true;
		...
		continue;
	}

ha->sync_cnt stays 0 and the filter counter is not raised.
enic_set_vf_rx_mode() then maps -EACCES to 0, so the core does not retry.

On the next callback the same address passes the check above again and
takes a projected slot again. enic_vf_count_addrs() also keeps counting it
in uc_count/mc_count.

Take 31 valid unicast addresses plus one NOT_PERMITTED address that comes
first in dev->uc. The rejected entry and 30 valid addresses fill the
31-entry projection, so only 30 filters are installed. The last valid
address is never tried, even though the PF has a free slot.

Because uc_count is 32, PROMISCUOUS is requested. If PF policy denies it
(an untrusted VF), is traffic to that untried valid address silently
dropped? Multicast behaves the same way with 32 valid addresses plus one
rejected address.

The all-zero exclusion in enic_vf_secondary_addr_valid() covers only one
INVALID address:

	!is_zero_ether_addr(ha->addr) &&

The commit message acknowledges this limitation ("a rejected ADD can leave
an exact filter slot free while a later eligible address remains
untried"). It says the problem was reproduced with a mocked PF and that
reproduction with a supported PF is still pending.

Could permanent ADD denials be remembered per address, so they are not
collected and counted again on every update? As it stands, every
receive-mode update also resends ADDs that the PF has already denied
permanently.

[ ... ]

> +	broad_enable_needed = flags & broad_modes & ~applied_broad;
> +	broad_withdrawal = applied_broad & ~flags;
> +	if (broad_enable_needed) {
> +		/* Establish newly required broad coverage before an independent
> +		 * exact-address rejection can block it. Retain currently applied
> +		 * broad modes while establishing the newly required modes.
> +		 */
> +		prefilter_flags = flags;
> +		prefilter_flags |= applied_broad;
> +		err = enic_vf_set_pkt_filter(enic, prefilter_flags,
> +					     &applied_flags);
> +		if (err) {
> +			/* A combined transition retains the old applied broad mode
> +			 * until the new one is established. If that request fails, the
> +			 * stale mode may remain active outside the requested policy.
> +			 */
> +			if (broad_withdrawal &&
> +			    !READ_ONCE(enic->mbox_tx_poisoned) &&
> +			    !READ_ONCE(enic->vf_mbox_reconnect_required))
> +				enic_mbox_vf_require_reconnect(enic);
> +			return err;
> +		}

[Severity: Medium]
Should this early return apply only when broad_withdrawal is set?

If broad_enable_needed is set and broad_withdrawal is not, there is no
stale broad acceptance to fence. A failed enable still skips
enic_vf_sync_mac_filters() for this snapshot.

enic_mbox_vf_handle_set_pkt_filter_reply() maps an ENIC_MBOX_ERR_GENERIC
ret_major to -EIO without requesting reconnect. Suppose the PF keeps
rejecting the broad request as a whole-request error instead of returning
a reduced applied mask. Then every callback fails here while
IFF_PROMISC/IFF_ALLMULTI is set or a class overflows. The core gives up
after a bounded number of retries:

net/core/dev_addr_lists.c:netif_rx_mode_schedule_retry() {
	...
	if (dev->rx_mode_retry_count >= NETIF_RX_MODE_RETRY_MAX) {
		netdev_err(dev, "rx_mode retry limit reached, giving up\n");
		return;
	}
	...
}

Would new multicast joins or macvlan unicast addresses then never get
their exact filters installed, even though installing them could only add
coverage? This assumes the PF answers SET_PKT_FILTER with a whole-request
error rather than an applied mask.

[ ... ]

> +	err = enic_vf_sync_mac_filters(enic, uc, mc);
> +	if (err == -EACCES) {
> +		/* Do not spend the core retry budget repeating an exact operation
> +		 * that the PF rejected permanently. Finish any independent packet
> +		 * policy change below before returning success.
> +		 */
> +		err = 0;
> +	}
> +	if (err)
> +		return err;
> +
> +	if (!target_filter_updated && filter_needed) {
> +		err = enic_vf_set_pkt_filter(enic, flags, &applied_flags);

[Severity: Low]
With dynamic debug enabled, doesn't this report the same PF denial
more than once per callback?

enic_set_vf_rx_mode() calls enic_vf_report_pkt_filter_denial() three
times:

- after the broad-enable phase
- after the broad-withdrawal phase
- unconditionally here

When either earlier phase ran, target_filter_updated is true, so both
final branches are skipped. applied_flags still holds the mask from the
earlier phase, so the same flags/applied_flags pair is reported again.

A standalone broad enable, or a partial withdrawal, that the PF denies
therefore logs "PF policy denied promiscuous receive mode" twice. A
combined transition, for example promiscuous to all-multicast, logs it
three times.

The else-if branch that copies enic->vf_pkt_filter_applied into
applied_flags is also effectively dead. It runs only when filter_needed
is false. That requires (flags & broad_modes) == 0, so the report that
follows can never print anything on that path.

This is only debug noise. Would it be simpler to report once, for
whichever phase last set applied_flags? For example: drop the two
intermediate calls, remove the else-if branch, and make this trailing
report conditional on target_filter_updated || filter_needed.

[Severity: Medium]
Can the other exact-sync errors block packet-filter changes that are only
applied in this final phase?

Only -EACCES is cleared above. These errors all return before this
enic_vf_set_pkt_filter() call:

- -EAGAIN from a SKIPPED ADD
- -ENOMEM from the kcalloc() calls
- -EOPNOTSUPP
- a whole-request ADD-only -EIO

Changes that are only applied here include:

- clearing CMD_PFILTER_MULTICAST or CMD_PFILTER_BROADCAST, for example
  "ip link set dev X multicast off"
- narrowing a broad mode that was requested earlier but denied by the PF.
  In that case applied_broad is 0, so neither broad_enable_needed nor
  broad_withdrawal is set. filter_needed is true only because
  vf_pkt_filter_requested != flags.

The bounded retry recovers from transient errors. If the PF keeps
answering an ADD with SKIPPED, every later callback returns at this point.
Would the PF then keep the stale flags indefinitely? For example, it could
keep delivering multicast after the user disabled it, or keep a
PROMISC/ALLMULTI request the VF no longer wants.

The -EACCES path already aims to "Finish any independent packet policy
change below". Could the other ADD-side errors take the same path before
returning?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
