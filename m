Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540457;
	b=BRhXVgmTXFoZsrrUiqEQFIvB0k8geQb1WBOPuU7geqyxGTUhAk2z6zbiJtujHKYACWu+
	 +Y6ur3wczZ+L70yC8s07BYwuAEgRCgMAiwX6NcGUKkzVkTLi35SNCjODUXjE3dNjjMuJA
	 W3ISVRM+lEVevqPEONSFLS9mKkmbalAh1YUG4WaYYiS/+EZCB8KLrahHH8SkcdTFoFA9z
	 60UYTXEjx0CeuKxJYC7u12q7Lzhwn39t6X5NWpyNyLO3LqpTRxTWIJ1BaTicncJWJr03I
	 DPWsHtGPpJyW2uKSK51cxt6w6gskbK9kiIvv/lVtKy6rjyP7daeXIFal/B+Rdu4vZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540457;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nxrJ1AQ0C70E1LUCi3t869EATJpqSHPhLZ1Y4nOhzrI=;
	b=aix0NtuDoeeI6mZhR5ilw41RrAHbi4S34cDdZzPOYbUkk/vauam0qnnngcu7Bwwmcr9J
	 TgkWmD1y6U8lnZE7bGc71Aw39Kwd+PQNns6xZEQ+zH7UPBKtMG3UD/Y2sCwf8GjasljM/
	 RNZS9AWewufZ3ctLgGNKAqV1g37IuYz0KkMaDms39ndAsD8wv69kE48WoG0KAHUddSK8b
	 0tqcGzRJxFD7qVXcwB4lgJVLpWoHLBLzWT4CQSyAxEpag8ZWBQCwRchtCuo6cRXOxK6hq
	 96esjh5PUM5RubCVsty0H6zPh+5CEBnW/B2oyQUT7+/ffG2YS6cD5ECUjf8Tufx6rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEOAfDsZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A458D606A33D;
	Thu, 17 Dec 2026 20:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEOAfDsZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89BE1F000D9;
	Thu, 17 Dec 2026 20:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540457;
	bh=nxrJ1AQ0C70E1LUCi3t869EATJpqSHPhLZ1Y4nOhzrI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gEOAfDsZypYMpoe2/RsKPTEE8lBFiV0ins/tRnlqTV6tGVjRxFwkjbr52Gvbqn0nz
	 R9H72SEjOChR+NrNAjWTuIdk91aOl8Ss2TSRzvd0rBF6SRypal8s+3+8lLa2xvPyJZ
	 rnOoHPoWcc7/5VfZmPhXzv2PAYR7kG4DPg21RfW28hPIlPEc+rdfsCx9clDphra3Qt
	 sj7exonFjdPJnH3rz6vmKpID9LRpmPf1HpVDx3h0Y/qwDmAb4pFwOzQhzRNgui3C9B
	 0RbOisnLtqk0rXw9Re8GguZaXVsz6Dgp6L9WHW5GqLDReANP5TknqbJ12G8zu87jkO
	 eyLNBBaLUcbhQ==
Subject: Re: [PATCH net-next v7 05/10] enic: recover V2 VF mailbox after
 request failure
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:36 +0000
Message-ID: <179754045624.3147.4336355136682688644@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-5-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-5-242d103cf9dc@cisco.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For a V2 VF, enic_dev_hang_reset_start() now sends
  `vnic_dev_cmd(vdev, CMD_HANG_RESET, ...)` directly and…
- [Medium] enic: CMD_INIT issued before CMD_IG_VLAN_REWRITE_MODE in
  enic_reset()
- [Low] In enic_reset() and enic_hang_reset() (formerly
  enic_tx_hang_reset()), drivers/net/ethernet/cisco/enic/enic_main.c,…

--

enic: recover V2 VF mailbox after request failure

This patch recovers the V2 VF mailbox after a lost or inconsistent reply
or a send completion timeout. Recovery uses a new vf_mbox_recovery_work
item that shares the Tx hang reset sequence. VF reset now registers with
the PF before the datapath is reopened, an RX quarantine flag is added,
and PF notification ACKs are deferred to a work item.

Link: https://lore.kernel.org/r/179648809418.3146.9244959051160965661@kernel.org

> diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
> index e0908adfa7f0d..99ec17ac44da9 100644
> --- a/drivers/net/ethernet/cisco/enic/enic_main.c
> +++ b/drivers/net/ethernet/cisco/enic/enic_main.c

[ ... ]

> @@ -2072,10 +2149,18 @@ static int enic_dev_open(struct enic *enic)
>  static int enic_dev_hang_reset_start(struct vnic_dev *vdev, int arg)
>  {
>  	struct enic *enic = vnic_dev_priv(vdev);
> +	u64 a0 = (u32)arg, a1 = 0;
>  	int err;
>  
> +	/* A V2 VF recovers with the hang-reset pair; issue CMD_HANG_RESET
> +	 * directly to skip the generic helper's CMD_CAPABILITY round-trip on
> +	 * the VF command path.
> +	 */
>  	spin_lock_bh(&enic->devcmd_lock);
> -	err = vnic_dev_hang_reset(vdev, arg);
> +	if (enic_is_sriov_vf_v2(enic))
> +		err = vnic_dev_cmd(vdev, CMD_HANG_RESET, &a0, &a1, 1000);
> +	else
> +		err = vnic_dev_hang_reset(vdev, arg);
>  	spin_unlock_bh(&enic->devcmd_lock);
>  
>  	return err;
> @@ -2084,10 +2169,18 @@ static int enic_dev_hang_reset_start(struct vnic_dev *vdev, int arg)
>  static int enic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
>  {
>  	struct enic *enic = vnic_dev_priv(vdev);
> +	u64 a0 = 0, a1 = 0;
>  	int err;
>  
> +	*done = 0;
>  	spin_lock_bh(&enic->devcmd_lock);
> -	err = vnic_dev_hang_reset_done(vdev, done);
> +	if (enic_is_sriov_vf_v2(enic)) {
> +		err = vnic_dev_cmd(vdev, CMD_HANG_RESET_STATUS, &a0, &a1, 1000);
> +		if (!err)
> +			*done = a0 == 0;
> +	} else {
> +		err = vnic_dev_hang_reset_done(vdev, done);
> +	}
>  	spin_unlock_bh(&enic->devcmd_lock);

[Severity: Medium]
For a V2 VF, enic_reset() now sends CMD_INIT through
enic_vnic_dev_init() straight after enic_dev_soft_reset(). The ingress
VLAN rewrite mode is still set further down, by
enic_dev_set_ig_vlan_rewrite_mode() after enic_init_vnic_resources()
and enic_set_rss_nic_cfg(). On this path CMD_IG_VLAN_REWRITE_MODE
therefore reaches the firmware after CMD_INIT.

Commit 69161425800a ("enic: Bug Fix: Reorder firmware devcmds -
CMD_INIT and CMD_IG_VLAN_REWRITE_MODE") made the firmware's ordering
rule explicit: the rewrite mode has to be set before CMD_INIT.
enic_probe() still follows that rule, and its comment says so ("Set
ingress vlan rewrite mode before vnic initialization").

enic_reset() ignores the return value of
enic_dev_set_ig_vlan_rewrite_mode(). If the firmware rejects or ignores
the late command, the recreated VF LIF runs with its default rewrite
mode and nothing reports it.

Could the rewrite mode be set between enic_dev_soft_reset() and
enic_vnic_dev_init() for a V2 VF, as probe does? If so, should its
error be checked on this path too, given that probe treats a failure
as fatal?

[ ... ]

> @@ -2139,9 +2232,13 @@ static int enic_dev_hang_reset(struct enic *enic, bool *needs_init)
>  {
>  	int err;
>  
> +	*needs_init = false;
>  	err = enic_dev_wait(enic->vdev, enic_dev_hang_reset_start,
>  			    enic_dev_hang_reset_done, 0);
> -	*needs_init = !err && vnic_dev_hang_reset_uses_soft_reset(enic->vdev);
> +	if (!err && !enic_is_sriov_vf_v2(enic)) {
> +		*needs_init =
> +			vnic_dev_hang_reset_uses_soft_reset(enic->vdev);
> +	}

[Severity: Medium]
For a V2 VF, enic_dev_hang_reset_start() and enic_dev_hang_reset_done()
no longer go through vnic_dev_hang_reset() and
vnic_dev_hang_reset_done(). Those helpers check the capability first.
When the native command is not supported, they fall back to SOFT_RESET:

drivers/net/ethernet/cisco/enic/vnic_dev.c:vnic_dev_hang_reset() {
	vdev->hang_reset_uses_soft_reset = false;
	if (vnic_dev_capable(vdev, CMD_HANG_RESET)) {
		return vnic_dev_cmd(vdev, CMD_HANG_RESET,
				&a0, &a1, wait);
	}
	...
	vdev->hang_reset_uses_soft_reset = true;
	return vnic_dev_soft_reset(vdev, arg);
}

Here *needs_init is also forced to false for a V2 VF. That means the
CMD_INIT the soft reset fallback needs can no longer run.

What happens if firmware or the PF rejects CMD_HANG_RESET for a V2 VF?
enic_dev_wait() would fail in the start callback, and enic_hang_reset()
then does:

	err = enic_dev_hang_reset(enic, &needs_init);
	if (err) {
		enic_detach_after_recovery_failure(enic);
		goto hang_reset_out;
	}

Two paths reach this code. One is the Tx watchdog:
enic_tx_hang_reset()->enic_hang_reset(enic, false). The other is every
mailbox fault: enic_vf_mbox_recovery_work()->enic_hang_reset(enic, true).
Either way, the VF would stay detached with carrier off. Before this
patch, the generic helper would have fallen back to SOFT_RESET plus INIT.

The commit message states the dependency ("That path needs a PF which
permits the reset, status and INIT commands"). Is it guaranteed that
every V2 VF firmware and PF combination accepts the native
HANG_RESET/HANG_RESET_STATUS pair?

enic_reset() still uses SOFT_RESET followed by INIT for the same device
type. So the two recovery entry points now assume different firmware
capabilities. Could the VF path keep the capability check, or fall back
to the soft reset sequence?

[ ... ]

> @@ -2373,46 +2500,104 @@ static void enic_admin_chan_reopen(struct enic *enic)

[ ... ]

>  static void enic_reset(struct work_struct *work)
>  {

[ ... ]

>  	if (enic_has_admin_chan(enic)) {
> -		enic_admin_channel_close(enic);
> +		int close_err = enic_admin_channel_close(enic);
> +
> +		if (close_err && enic_admin_channel_is_quarantined(enic))
> +			netdev_err(enic->netdev,
> +				   "Admin queue did not stop: %d\n", close_err);
> +		else if (close_err)
> +			netdev_warn(enic->netdev,
> +				    "Admin QP disable returned: %d\n",
> +				    close_err);
>  		/* Channel close has drained registration replies. */
>  		if (enic_is_sriov_vf_v2(enic))
>  			WRITE_ONCE(enic->vf_registered, false);
>  	}
> -	if (enic_admin_channel_is_quarantined(enic)) {
> -		/* Core close excludes netpoll and clears __LINK_STATE_START first. */
> -		dev_close(enic->netdev);
> -		goto reset_out;
> -	}
> +	if (READ_ONCE(enic->datapath_open))
> +		stop_err = __enic_stop(enic->netdev);
>  
> -	stop_err = enic_stop(enic->netdev);
>  	if (enic_is_sriov_vf_v2(enic))
>  		enic_mbox_vf_link_state_reset(enic);
>  	if (stop_err || enic_control_dma_unresolved(enic)) {
> +		err = stop_err ?: -EBUSY;
>  		netdev_err(enic->netdev,
>  			   "Recovery blocked after close (datapath stop %d)\n",
>  			   stop_err);

[Severity: Low]
Now that dev_close() is gone, what state should the netdev be left in
when enic_admin_channel_close() leaves the admin channel quarantined?

In that case the worker calls __enic_stop() only if datapath_open is set.
enic_control_dma_unresolved() then returns true and the reset is
abandoned with -EBUSY. The netdev keeps IFF_UP and __LINK_STATE_START
with carrier off. Before this patch it was taken administratively down.

enic_hang_reset() has the same change. Both workers also drop the
post-reopen dev_close() for a quarantined V2 VF. The enic_has_admin_chan()
branch covers a V2 PF as well as a V2 VF.

The commit message only says that the VF "can remain administratively up
with carrier off" after a second mailbox fault interrupts datapath
reopen. Could it also say that any admin channel quarantine during reset
now leaves the device up?

The removed comment said dev_close() was used because core close
"excludes netpoll and clears __LINK_STATE_START first". Is that netpoll
exclusion still needed? While IFF_UP stays set, it looks like
enic_poll_controller() can still be called on the stopped device.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
