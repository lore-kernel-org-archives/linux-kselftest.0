Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540456;
	b=R2dqVBLcBO303BfVPw/NHLl9jCujUamy0aBOf7ghks9xEqGjBHGGodM9wW/ki0ioioLg
	 55DO17qgOVnjmWr0rzCrXwa6ioEHN7O2seKzIa56i9z6yxurvbq5yVP1uyKbFpxC/B9g0
	 JL1KF1bpGd6y5m4jrc0CNQCX0hFQBMvmExqfmX2wU0lFHrqNpiVRwI6m0D0GgR8e+U/P7
	 VuIucq280p7FTsmUIFLIi29DymcMy1k3RsQ37D9WQaIRQ/rz4m4FKwqqIwH7jz9pBUrnl
	 bhJa7IHPznaBb5AvkWMG+WTvHSs6yEkm/iMl7O54GRhMTg1QNW5angdWYJrwUJ5dGDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540456;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CD2OqY4stLBL1V+BTCsOWqoAm1ZdzHOOY3fPM7gxQoA=;
	b=gpLOWCvyJDB8fFrsBf07jy14vrMWkaWmAqLkk/fiP8a3VmI/1IrQIU1DS9vsQKPqrWb5
	 LpuDBincFU6uWt2GXpQpyhn0NWHBGmA2hB/G74xRuqMZzWLr2tKK78+Xox9FNx0YFIFcG
	 Y/N20Ni54DLfEO0uI3VDLJ4euxnYugOJ3ORpG48QdYmoViax0QDq4iBA5aqUOwQskg+f5
	 EdOcWDnpYAFoBZ1C9Rk1n32vD5sCCxoNRzfsJdyL3Edx80i0k0xxf6ij695ooxI8QRNG+
	 TswXfno2Aq0/C6dCY+/9nAKBcxz6ron7C/V3MkI+AefzICR5qwzLYwzZW9v3d6PULPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qbdi1Txt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5488D606A32F;
	Thu, 17 Dec 2026 20:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qbdi1Txt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF251F000D9;
	Thu, 17 Dec 2026 20:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540456;
	bh=CD2OqY4stLBL1V+BTCsOWqoAm1ZdzHOOY3fPM7gxQoA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qbdi1Txt70EXgfxhGKaBXPnyRRKblbVl1oow34HYa0JHk5c+4Bv7Hjm3EGyxBgjum
	 psHp9xEWiT7P6V191FnM6P3ZPgio6XkZehM/a/Z0eYlOyyV1hJCRzDlLF7Zqs/IreZ
	 4zsW6tWkzUK8xFFT3SCDJy0Z6LxLF7A3X2Cmmlhhoq4kCTAEqBHhrCEnIcSVAkQOtG
	 qrgL/UtUj/aAi/7WcltbnSd7pIrOQb96nQKqH1Bs7aKQD4b6kgrYD1VQ/+iaygNWS/
	 /3nloxgV/lbB/btil19X9LKpdUda8DB8avpoEaFAq6gpi/Os2NAWyYxfsNS1qmBixl
	 b4Adh+CelCiFg==
Subject: Re: [PATCH net-next v7 02/10] enic: track datapath state through stop
 and reset
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:34 +0000
Message-ID: <179754045483.3147.9461552270752026056@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-2-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-2-242d103cf9dc@cisco.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] When vnic_wq_disable()/vnic_rq_disable() fails, a queue can
  still be RUNNING.
- [Medium] enic_reset() and enic_tx_hang_reset() can leave the device in
  a stopped-but-UP state that still accepts a user reopen, which skips…
- [Medium] After a queue-disable failure, enic_stop() takes the new
  stop_failed path.
- [Medium] Both recovery workers now skip the firmware device reset
  whenever enic_stop() reports a queue-disable failure.
- [Medium] enic: missing presence and MTU guards in
  enic_change_mtu_work() after reset
- [Medium] enic: interrupts left unmasked after napi_disable() and
  enic_free_intr()
- [Low] The commit fixes several long-standing upstream bugs but has no
  Fixes: tag, and it bundles many independent changes into one patch.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  edits this function and leaves the error path unchanged.
- [High] This problem wasn't introduced by this patch, but
  vnic_dev_notify_unset() frees the coherent notify buffer before…

--

enic: track datapath state through stop and reset

This commit adds a datapath_open flag so that enic_stop() tears down
software state only once. enic_stop() now frees IRQs before the queue
disables, tries every disable, and detaches the netdev if a stop, reset
or init fails. Runtime reset and INIT devcmds are now serialized under
devcmd_lock, the legacy hang reset fallback polls for soft reset
completion before INIT, and ring changes are rejected on a detached
device.

> diff --git a/drivers/net/ethernet/cisco/enic/enic_ethtool.c b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
> index 61541fb8db7b7..d69963755b6be 100644
> --- a/drivers/net/ethernet/cisco/enic/enic_ethtool.c
> +++ b/drivers/net/ethernet/cisco/enic/enic_ethtool.c

[ ... ]

> @@ -409,6 +412,8 @@ static int enic_set_ringparam(struct net_device *netdev,
>  	}
>  	if (running)
>  		dev_close(netdev);
> +	if (!netif_device_present(netdev))
> +		return -ENODEV;
>  	c->rq_desc_count =
>  		ring->rx_pending & 0xffffffe0; /* must be aligned to groups of 32 */
>  	c->wq_desc_count =

[Severity: High]
This isn't a bug introduced by this patch, but this function is being
changed here. What happens if enic_alloc_vnic_resources() fails after
dev_close()?

	err = enic_alloc_vnic_resources(enic);
	if (err) {
		netdev_err(netdev,
			   "Failed to alloc vNIC resources, aborting\n");
		enic_free_vnic_resources(enic);
		goto err_out;
	}

This leaves every vnic_rq and vnic_wq freed, and vnic_rq_free() sets
rq->ctrl = NULL. err_out only restores the old descriptor counts.

A later ip link set up would then reach:

enic_open()
  vnic_rq_enable(&enic->rq[i].vrq)
    iowrite32(1, &rq->ctrl->enable)

with rq->ctrl == NULL. Can this oops?

There is a second case. If dev_open() fails after a successful
reallocation, err_out restores the old c->rq_desc_count and
c->wq_desc_count, but the rings are sized for the new counts. Is that
intended?

> diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
> index a35ec6929f45e..e0908adfa7f0d 100644
> --- a/drivers/net/ethernet/cisco/enic/enic_main.c
> +++ b/drivers/net/ethernet/cisco/enic/enic_main.c

[ ... ]

> @@ -1846,8 +1861,14 @@ static int enic_stop(struct net_device *netdev)
>  {
>  	struct enic *enic = netdev_priv(netdev);
>  	unsigned int i;
> +	int stop_err = 0;
>  	int err;
>  
> +	/* IFF_UP can outlive a failed internal recovery. Stop software once. */
> +	if (!READ_ONCE(enic->datapath_open))
> +		return 0;
> +	WRITE_ONCE(enic->datapath_open, false);

[Severity: Medium]
enic_change_mtu_work() is not touched by this patch. Does it still
behave once a failed or blocked reset leaves the netdev IFF_UP with
datapath_open false?

On dynamic vNICs and SR-IOV VFs, enic_mtu_check() queues
change_mtu_work from the notify path. Nothing cancels it before
enic_remove(). If it runs after an aborted reset, enic_stop() has
already called enic_dev_notify_unset(), so vnic_dev_mtu() returns 0.
The worker then does:

enic_change_mtu_work()
  new_mtu = vnic_dev_mtu(enic->vdev)   <- 0, notify unset
  _enic_change_mtu(netdev, new_mtu)
    enic_stop()                        <- returns 0 at once
    WRITE_ONCE(netdev->mtu, new_mtu)
    enic_open()

The reset worker may have detached the device. In that case
enic_open() fails with -ENODEV and netdev->mtu stays at 0. The return
value is discarded, and the worker logs "interface MTU set as 0".

The worker may instead have bailed out without detaching, for example
through the enic_control_dma_unresolved() branch or a plain
enic_open() failure inside the reset. The device is then still
present, and enic_open() can succeed with netdev->mtu == 0.
enic_rq_alloc_buf() sizes RX buffers as netdev->mtu + VLAN_ETH_HLEN,
so the RQs get 18 byte buffers. The datapath also comes back up
without the soft or hang reset that the worker refused to issue, and
the V2 VF admin channel stays closed.

This path also bypasses netif_set_mtu_ext(), so ENIC_MIN_MTU and
ENIC_MAX_MTU are never enforced on the firmware value.

This patch makes an IFF_UP netdev with a stopped datapath an expected
outcome of failed recovery. It adds netif_device_present() checks to
the reset workers and enic_set_ringparam(), but not to this worker.
Should _enic_change_mtu() or enic_change_mtu_work() check
netif_device_present() and datapath_open, and reject a zero or
out-of-range MTU? Or should the reset workers cancel change_mtu_work
before they stop the datapath?

[Severity: High]
After a queue disable fails and enic_stop() takes stop_failed,
datapath_open is already false. Does that turn every later enic_stop()
into a no-op, including the one that unregister_netdev() calls from
enic_remove()?

If so, the queue disables and enic_dev_notify_unset() are never
retried. enic_control_dma_unresolved() does not account for a failed
datapath stop either:

static bool enic_control_dma_unresolved(struct enic *enic)
{
	return enic_admin_channel_is_quarantined(enic) ||
	       READ_ONCE(enic->sriov_stats_dma_unresolved);
}

So enic_remove() takes the ordinary teardown path:

enic_remove()
  unregister_netdev()
    enic_stop()               <- returns 0
  enic_dev_deinit()           <- frees WQ/RQ/CQ rings
  enic_dev_close()
  vnic_dev_unregister()       <- dma_free_coherent() of vdev->notify
  ...
  pci_disable_device()

Can a vNIC whose queue never cleared RUNNING still DMA completions,
descriptor fetches or notify writes into this freed memory before
pci_disable_device()? The comment in enic_remove() saying "All generic
queues and CPU entry points followed ordinary teardown" would not hold
here.

The enic_open() error path has the same problem: it detaches the
device after an RQ disable fails, while that RQ still has posted
buffers.

The commit message says "This software flag does not prove DMA has
stopped". In the baseline, the reset workers still issued a soft or
hang reset after a failed stop. With this patch they skip that reset
when stop_err is set, and remove no longer retries the stop. Is
anything left that quiesces the device before these frees?

> +
>  	for (i = 0; i < enic->intr_count; i++) {

[ ... ]

>  	for (i = 0; i < enic->rq_count; i++) {
>  		err = vnic_rq_disable(&enic->rq[i].vrq);
> -		if (err)
> -			return err;
> +		if (err && !stop_err)
> +			stop_err = err;
>  	}
> +	if (stop_err)
> +		goto stop_failed;
>  
>  	enic_dev_notify_unset(enic);

[Severity: High]
This isn't a bug introduced by this patch, but enic_dev_notify_unset()
ends up in vnic_dev_notify_unset(), which frees the notify buffer
before it tells firmware to stop writing to it:

int vnic_dev_notify_unset(struct vnic_dev *vdev)
{
	if (vdev->notify) {
		dma_free_coherent(&vdev->pdev->dev,
				  sizeof(struct vnic_devcmd_notify),
				  vdev->notify, vdev->notify_pa);
	}

	return vnic_dev_notify_unsetcmd(vdev);
}

vnic_dev_notify_unsetcmd() sends CMD_NOTIFY with paddr = 0 only after
the free. Can firmware DMA a notify update (link state, error, msglvl)
into the freed coherent buffer during that window?

Would sending the unset command first and then freeing the buffer
close the window?

> -	enic_unset_affinity_hint(enic);
> -	enic_free_intr(enic);
>  

[Severity: Medium]
enic_stop() masks every vector and calls enic_synchronize_irqs()
before napi_disable(). A NAPI poll that is already scheduled still
runs to completion inside napi_disable(). enic_poll(),
enic_poll_msix_wq() and enic_poll_msix_rq() all finish with
vnic_intr_unmask().

On a shared INTx line, enic_isr_legacy() also unmasks io_intr when
another device's interrupt arrives:

	pba = vnic_intr_legacy_pba(enic->legacy_pba);
	if (!pba) {
		vnic_intr_unmask(&enic->intr[io_intr]);
		return IRQ_NONE;	/* not our interrupt */
	}

Nothing masks the vectors again after that. With this patch,
enic_free_intr() runs before vnic_wq_disable(), vnic_rq_disable() and
enic_dev_notify_unset(). Any completion, error or notify event raised
while the queues are being disabled then has no handler.

For INTx the line is level triggered and shared. Could an unhandled
assertion from the vNIC make the kernel report "nobody cared" and
disable the line for the other devices on it? For MSI, free_irq()
does not mask the source in the device either.

On the stop_failed path this window has no end. The queue that failed
to stop may still be running, and the notify buffer is still
registered with firmware. A clean stop does not mask the vectors
either, because vnic_intr_clean() only clears the credits.

Should enic_stop() mask all enic->intr[] entries again after the
napi_disable() loop and before enic_free_intr()?

[ ... ]

> @@ -1903,6 +1928,13 @@ static int enic_stop(struct net_device *netdev)
>  		vnic_intr_clean(&enic->intr[i]);
>  
>  	return 0;
> +
> +stop_failed:
> +	/* Prevent another open from treating this partial stop as a clean one.
> +	 * Generic queue DMA lifetime after a stop failure is separate work.
> +	 */
> +	enic_detach_after_recovery_failure(enic);
> +	return stop_err;
>  }

[Severity: Medium]
Does this path leak the RX page pools?

stop_failed skips vnic_wq_clean(), vnic_rq_clean() and
page_pool_destroy(). The driver never re-attaches the netdev, and
datapath_open is already false. That means the enic_stop() call from
unregister_netdev() in enic_remove() returns 0 at once, and removal
continues:

enic_remove()
  unregister_netdev()
    enic_stop()                  <- returns 0
  enic_dev_deinit()
    ...
    enic_free_vnic_resources()   <- WQ/RQ buf arrays freed, outstanding
                                    TX skbs and DMA mappings lost
    ...
    kfree(enic->rq)              <- last reference to the page pools
    kfree(enic->napi)

The pools were created with pp_params.napi = &enic->napi[i], and only
page_pool_destroy() clears p.napi. The pools stay listed, so a netlink
page pool dump would still reach:

page_pool_nl_fill()
    napi_id = pool->p.napi ? READ_ONCE(pool->p.napi->napi_id) : 0;

Is this a use-after-free read of the freed enic->napi array?

The enic_open() error path above does the same for any RQ whose
vnic_rq_disable() fails. It keeps that RQ's pool and then detaches the
device.

[ ... ]

> @@ -2305,19 +2409,34 @@ static void enic_reset(struct work_struct *work)
>  		goto reset_out;
>  	}
>  
> -	enic_stop(enic->netdev);
> +	stop_err = enic_stop(enic->netdev);
>  	if (enic_is_sriov_vf_v2(enic))
>  		enic_mbox_vf_link_state_reset(enic);
> +	if (stop_err || enic_control_dma_unresolved(enic)) {
> +		netdev_err(enic->netdev,
> +			   "Recovery blocked after close (datapath stop %d)\n",
> +			   stop_err);
> +		goto reset_out;
> +	}

[Severity: Medium]
What state does this leave the device in when enic_stop() succeeds but
enic_control_dma_unresolved() returns true? That can happen when
sriov_stats_dma_unresolved is set on a PF without an admin channel,
for example with V1 SR-IOV.

In that case this branch goes to reset_out without detaching and
without calling dev_close(). Every other new failure branch in these
workers detaches the device.

The netdev stays netif_running() and present, with datapath_open false
and carrier off. A later ip link set down does nothing because of the
datapath_open check in enic_stop().

The following ip link set up runs enic_open(). That only checks device
presence and VF V2 quarantine, not sriov_stats_dma_unresolved.

Wouldn't that re-enable the WQs and RQs without the soft reset this
worker refused to issue? The admin channel closed earlier in the
worker would also stay closed. enic_tx_hang_reset() has the same
branch.

[ ... ]

> @@ -2368,19 +2491,48 @@ static void enic_tx_hang_reset(struct work_struct *work)
>  	}
>  
>  	enic_dev_hang_notify(enic);
> -	enic_stop(enic->netdev);
> +	stop_err = enic_stop(enic->netdev);
>  	if (enic_is_sriov_vf_v2(enic))
>  		enic_mbox_vf_link_state_reset(enic);
> +	if (stop_err || enic_control_dma_unresolved(enic)) {
> +		netdev_err(enic->netdev,
> +			   "Recovery blocked after close (datapath stop %d)\n",
> +			   stop_err);
> +		goto reset_out;
> +	}
> +
> +	err = enic_dev_hang_reset(enic, &needs_init);

[Severity: Medium]
When enic_stop() fails a queue disable, this skips enic_dev_hang_reset()
entirely. The device stays detached: enic_stop() has already called
enic_detach_after_recovery_failure(), and nothing re-attaches it.

A TX hang seems like the case where a WQ is least likely to clear
RUNNING within the short poll in vnic_wq_disable():

	for (wait = 0; wait < 1000; wait++) {
		if (!(ioread32(&wq->ctrl->running)))
			return 0;
		udelay(10);
	}

CMD_HANG_RESET is the firmware command meant to recover that state.

IRQs are now freed before the disables. Could the worker issue the
reset, re-check the queues and then reopen? As written, a transient
stall leaves the interface detached until rebind or reboot.

The commit message says recovery stops on a failed stop, but not why
the reset itself is skipped. The same applies to enic_dev_soft_reset()
in enic_reset().

In the baseline, an MSI/MSI-X reopen after a failed stop also failed,
because the IRQs were still requested. So the lost recovery mainly
affects INTx.

[ ... ]

> diff --git a/drivers/net/ethernet/cisco/enic/vnic_dev.c b/drivers/net/ethernet/cisco/enic/vnic_dev.c
> index 92eec1455ceb8..a78bd58f950f5 100644
> --- a/drivers/net/ethernet/cisco/enic/vnic_dev.c
> +++ b/drivers/net/ethernet/cisco/enic/vnic_dev.c
> @@ -721,17 +721,23 @@ int vnic_dev_hang_reset(struct vnic_dev *vdev, int arg)
>  {
>  	u64 a0 = (u32)arg, a1 = 0;
>  	int wait = 1000;
> -	int err;
>  
> +	vdev->hang_reset_uses_soft_reset = false;
>  	if (vnic_dev_capable(vdev, CMD_HANG_RESET)) {
>  		return vnic_dev_cmd(vdev, CMD_HANG_RESET,
>  				&a0, &a1, wait);
> -	} else {
> -		err = vnic_dev_soft_reset(vdev, arg);
> -		if (err)
> -			return err;
> -		return vnic_dev_init(vdev, 0);
>  	}
> +
> +	/* enic_dev_wait() polls SOFT_RESET_STATUS. INIT follows reset completion
> +	 * in the driver, after the ordinary close has succeeded.
> +	 */
> +	vdev->hang_reset_uses_soft_reset = true;
> +	return vnic_dev_soft_reset(vdev, arg);
> +}

[Severity: Low]
This isn't a bug, but this hunk fixes long-standing upstream behaviour.
The legacy fallback used to send CMD_INIT right after starting
CMD_SOFT_RESET, without waiting for the reset to finish.

The same applies elsewhere in the patch. enic_stop() used to return on
the first disable error while IRQ handlers were still registered. The
reset workers also ignored a failed enic_open() and later ran
enic_stop() a second time.

Should these fixes carry Fixes: tags? Would they be easier to review
and backport if they were split out from the devcmd_lock
serialization, the detach-on-failure policy and the ring change
rejection?

The commit message only says the issues were found "while reviewing
the V2 VF mailbox series", so it is hard to tell which hunks fix
upstream behaviour.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
