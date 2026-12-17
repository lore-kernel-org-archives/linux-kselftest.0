Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540455;
	b=gFjqgUETrZ+kRTw/YznxdNenbEGiZ2P0tP4nvhBTt4DbQZx1sAHQAH4lvgvESvaVRX5m
	 rye2936B5cD3oFWh+dS2dHItdmve0GYsCAZ9DcWWgbQuRskZBOrNQVMlakXOgYfgQjcjo
	 ew2NTk9hldIglZjH8/2GPr9uUHk9/fBEH0/RQ/k85mgOk/U8e15Ffln/nrfufm/Yomsu3
	 lfiDt5WzUVxQho398A57dm/Hf9eoqWSjemzZrKTVS28QlYrLMeBGO4DvGF4n/5U3yTPKA
	 kOONDwaUBi4hY1Jl8uwEnIEnrgUZ7+HePv0lBpMg4YdJKObwtNoH/m1J9M7cFrXQvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540455;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tmx4qlbd2dsMlm0WuOm2/QAOpbQPWM+/Ujh3gy4zQ0s=;
	b=G51W9g2SjOJW3nLDDrm9BD8L+QKyQN8Kynvo7qiL5l5nFPphbuLHZgb+GOP0nhX8ZPKy
	 A25/DuBllo/1HCNeh+e11U95hOf5n0AO8jMJCiC7BWN2C34IiPER9Zo9/P+dZo7Qh1clR
	 PxkjhMxbvLH/UKxillJvhPho6RgZyBNllUGhoFup9JKdtwJeIrd0+Lqa403Zc39hd9PI0
	 CzPWLJDomuaXPUHbSHbUFmYd8vEO15pyZtuUamcLaeNA6nz4a6kIE4kDEaSo2uCZucg2/
	 DHK6dvVEYKf0BKgooQ1ZZIvZhEqzMz5jxCg/Cbgl4YlGccGE6y/ZGyZrNMN1n0Orpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ46g8Bn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167E6606A31D;
	Thu, 17 Dec 2026 20:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ46g8Bn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D0C1F000D9;
	Thu, 17 Dec 2026 20:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540454;
	bh=tmx4qlbd2dsMlm0WuOm2/QAOpbQPWM+/Ujh3gy4zQ0s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aQ46g8Bn3JRbOrm9sLAnoZsw4vkbtU14eCyi44gPQad2qECqnh+ll4pdOl2p8sRp5
	 1Ka/iRXLv3jTn29EfRW/+Iwn9FiV5NiVKtuZgLLrRf0SvvwwqW6OLKWIAcCNIlT2Hp
	 ba7csk0bMXeJWKhY5QAgTYTzNDAHhy4cZsoCpExHeDjs6pg18dI4lqEuDJG1ij2k3O
	 Mq3MC6EODWpW6Xaf0zGEMU8wNq10gxlemtPtPWlB6FOyMK2PlcfTNDEjMncEp72D3z
	 +H+2HDduaHV34awaQWc87AoL92HDDcZ8e4vOapgYdNd4vfOUvlZZX4vj7wAw/Q7tfA
	 05GuQSnWVcbSQ==
Subject: Re: [PATCH net-next v7 01/10] enic: hold the address list lock while
 resetting filter state
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:33 +0000
Message-ID: <179754045343.3147.11522654428974759301@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-1-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-1-242d103cf9dc@cisco.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The locking fix is incomplete.
- [Low] The commit message understates the bug being fixed and has no
  Fixes: tag.
- [Low] The commit body contains 'Codex split this locking change out of
  the VF mailbox recovery patch.' It refers to a 'VF mailbox recovery…

--

enic: hold the address list lock while resetting filter state

This patch takes netif_addr_lock_bh() around the __dev_uc_unsync() and
__dev_mc_unsync() calls in enic_reset_addr_lists(). The lock also covers
the reset of mc_count, uc_count and flags. The goal is to keep a
receive-mode update from seeing partially reset driver state.

> Resetting the address lists changes the same synchronization state that
> the receive-mode callbacks use. Hold the netdev address list lock across
> the unsync and the filter count reset so a receive-mode update cannot
> observe partially reset driver state.

[Severity: Low]
Does this description cover the whole bug? Before this patch,
enic_reset_addr_lists() called __dev_uc_unsync() and __dev_mc_unsync()
without addr_list_lock. Those wrap __hw_addr_unsync_dev(), which walks and
modifies the core-owned dev->uc and dev->mc lists.

The callers hold only RTNL. They are enic_reset(), enic_tx_hang_reset()
and the port profile path in enic_pp.c. Other paths change the same lists
under addr_list_lock without RTNL. One example is the IPv6 MLD calls to
dev_mc_add() and dev_mc_del().

So the old code could corrupt the shared net core lists. The damage was
not limited to leaving driver counters partially reset.

The unlocked unsync calls appear to date back to:

f009618ac57c ("enic: Update driver to use __dev_uc/mc_sync/unsync calls")

Should the message describe the list corruption and add a Fixes: tag, so
stable trees can find this?

> Codex split this locking change out of the VF mailbox recovery patch.

[Severity: Low]
This isn't a bug, but could this sentence be dropped or replaced? It does
not name the "VF mailbox recovery patch" by subject, link or commit id. A
later reader of the git history can't tell what it refers to.

> diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
> index dde9098357d16..a35ec6929f45e 100644
> --- a/drivers/net/ethernet/cisco/enic/enic_main.c
> +++ b/drivers/net/ethernet/cisco/enic/enic_main.c
> @@ -1038,12 +1038,13 @@ void enic_reset_addr_lists(struct enic *enic)
>  {
>  	struct net_device *netdev = enic->netdev;
>  
> +	netif_addr_lock_bh(netdev);
>  	__dev_uc_unsync(netdev, NULL);
>  	__dev_mc_unsync(netdev, NULL);
> -
>  	enic->mc_count = 0;
>  	enic->uc_count = 0;
>  	enic->flags = 0;
> +	netif_addr_unlock_bh(netdev);
>  }

[Severity: High]
Is only half of the reset and rebuild sequence protected here?
enic_reset() and enic_tx_hang_reset() call enic_open() right after this.
_enic_change_mtu() also calls enic_open() on a running device. enic_open()
then rebuilds the same state without addr_list_lock:

enic_reset()
    enic_reset_addr_lists(enic);    <- under addr_list_lock
    ...
    enic_open(enic->netdev)
        enic_set_rx_mode(netdev);   <- RTNL only

enic_set_rx_mode() writes enic->flags and then runs:

	if (!promisc) {
		__dev_uc_sync(netdev, enic_uc_sync, enic_uc_unsync);
		if (!allmulti)
			__dev_mc_sync(netdev, enic_mc_sync, enic_mc_unsync);
	}

These calls walk and modify dev->uc and dev->mc through
__hw_addr_sync_dev(). The sync and unsync callbacks also change
enic->uc_count and enic->mc_count.

IFF_UP stays set across these internal reopen paths. enic does not use
ndo_set_rx_mode_async or the ops lock. That means the core legacy path can
call enic_set_rx_mode() at the same time while holding only addr_list_lock:

ipv6_sock_mc_join()
    igmp6_group_added()
        dev_mc_add()
            netif_addr_lock_bh()
            __dev_set_rx_mode()
                enic_set_rx_mode()

In this tree that multicast join takes no RTNL and needs no privilege.

One side holds RTNL and the other holds addr_list_lock, so nothing
excludes the two. Right after enic_reset_addr_lists() has zeroed every
sync_cnt, could both CPUs sync the same entry? That would bump sync_cnt
and refcount twice and double count mc_count. It would also program a
duplicate filter.

Could both CPUs also flush the same stale entry in __hw_addr_sync_dev()?
That would call __hw_addr_del_entry() twice on it, which means a double
list_del() and kfree_rcu().

This is still present at the end of the series. enic_open() still calls
enic_set_rx_mode(netdev) without the lock for every device that is not a
V2 VF. Only V2 VFs move to netif_rx_mode_schedule_update().

Would it work to wrap the enic_set_rx_mode() call in enic_open() with
netif_addr_lock_bh() and netif_addr_unlock_bh()? Calling dev_set_rx_mode()
there would be another option. The callees only take devcmd_lock with
spin_lock_bh() and do not sleep.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
