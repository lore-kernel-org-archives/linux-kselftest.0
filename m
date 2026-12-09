Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844605;
	b=wiHNW+EbsPbdclL5hD2SJO5VqCxFKKNXNiwTCpZT22aBp3i6XpQeWTRGT/fhaV9Kh3rS
	 XlTI57tpEG0mKvj03vF7pj3ddL6cC2Cu5ua3b0vLkRiWo3wCE6Ud+BOk1jXxQmZkZmn7s
	 ZXs8qNYFl4SfHPw2vDryuqgJF2PjVNXPEW4XxQ2is8i01nnuqRvpa3NHpqEFrcmqwkieZ
	 CQDGyI5ccJXCMzlOk6VcZ1XvKM9w/IGvVM+3K0P3nifv1MoU0T2MGuohwjemJrvsdHldb
	 V/afNdqmCTb9D2jzOoPxiG+quisvzjj9hpPIwfvx/Je23JpFx6nLWj/3LN9ZKGQOaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844605;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tK/a05rTqE8ZL0PXXbMzuWXnF6CijCi32Bv9Qi3kXb8=;
	b=48Op7W1Y2UsaAC4ve1BbqFQ6tR9WxaAIk7cifY+JH54GOXHaUyGrpX6EwJmEzCapWOL3
	 4kFnMoiEYvvBFNaD/f3FT0T0u54G+Lq1OZq6oR2GSS9fkBHXbO9r/XRzbG4IbKRGYyZcM
	 1UbMUNIk5d1iXjkp/+eTKesyh3e9GkMKpcxbc0/iBuS+DTmukwuUsjNWBCxiZ4XfkwzOo
	 nhg6TTKqgnNFH7m/qku13mgfHFGu20+MXyW824niaQWr1PfkzHLquO3YOjFfdGkYbgOPR
	 ayw1VqFEalBRnVZrPFZfd0DhtE1+7AdNEK6dbNyc+LPMt8gjrTVjEyavFH5LJ7wBdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laE7b8NW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDC1606A32D;
	Wed,  9 Dec 2026 19:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laE7b8NW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2761F00A04;
	Wed,  9 Dec 2026 19:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844605;
	bh=tK/a05rTqE8ZL0PXXbMzuWXnF6CijCi32Bv9Qi3kXb8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=laE7b8NWsrxJfNXugfsUWz8O3yFlEuFCN3FhjxqBxgnVWWgrzCJaTx59yH+wG7fZO
	 3E0QvhqYRwSPjOsSln2fAIvO24R5SusFn2ljTCX1L1haGBuqhGsQ/PLvAbTRCsOi9/
	 Ik3je8t5t7o7YA4DXnLFcGTFAx8cNRX3qil1jmyRYKicF2NR2B2+tr3rGQvlRM/Iq2
	 NiwDWiV+L+yVODe+41yKFUyjlUySQ0BpKvIZMCzhv3s7kkkWVhCn/QHb4eyacGDaLp
	 HobF7+oa/LLEs1moKUGZ46VGuTpo3xTD0ICu2/DBLfaFYhrakm2c8xoemCuExI9EDc
	 CEb+0TyA4FajQ==
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: netpoll_basic: check
 traffic still flows after netpoll
From: netdev-bot+sashiko@kernel.org
To: joe@dama.to
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 leitao@debian.org, matttbe@kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 09 Dec 2026 19:30:04 +0000
Message-ID: <179684460436.3148.7414116316120804613@kernel.org>
In-Reply-To: <20261208192840.2808568-3-joe@dama.to>
References: <20261208192840.2808568-3-joe@dama.to>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] check_traffic_flows() in
  tools/testing/selftests/drivers/net/netpoll_basic.py (lines 359-364)…
- [Low] The module docstring in
  tools/testing/selftests/drivers/net/netpoll_basic.py (lines 14-16)…
- [Low] The TX-timeout assertion in check_traffic_flows()
  (netpoll_basic.py:365-366) is unlikely to catch a TX stall in this…

--

selftests: drv-net: netpoll_basic: check traffic still flows after netpoll

After the netconsole messages are sent, netpoll_basic.py now deletes the
netconsole target and waits longer than the usual TX watchdog timeout. It
then checks that the device still receives traffic and that no TX queue
timed out. The target is drivers that leave their IRQ masked after a
zero-budget netpoll NAPI poll.

> diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> index 331cdf46edca6..cebd5fba10d3b 100755
> --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py

[ ... ]

> @@ -62,6 +64,10 @@ MAPS: dict[str, int] = {}
>  BPF_THREAD: Optional[threading.Thread] = None
>  # Time bpftrace will be running in parallel.
>  BPFTRACE_TIMEOUT: int = 10
> +# Longer than the 5 s TX watchdog timeout most drivers use
> +TX_WATCHDOG_WAIT: int = 6
> +# Minimum packets received in 1 s once netpoll is idle
> +MIN_RX_PKTS: int = 1000

[ ... ]

> +def check_traffic_flows(ifname: str, tx_timeouts: int) -> None:
> +    """
> +    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
> +    masked after such a poll stops receiving once netpoll is idle, and its
> +    TX queue times out.
> +    """
> +    time.sleep(TX_WATCHDOG_WAIT)
> +    start = rx_packet_count(ifname)
> +    time.sleep(1)
> +    rx_pkts = rx_packet_count(ifname) - start
> +    if rx_pkts < MIN_RX_PKTS:
> +        raise KsftFailEx(f"Received {rx_pkts} packets in 1 s after netpoll")

[Severity: Medium]
Can this fail on a healthy device whose rtnl RX counters only update about
once per second?

The pass/fail decision comes from one rx_packets delta over a window of
about 1 s, and there is no retry.

On bnx2x, netdev stats only change from the timer, which re-arms itself at
current_interval = HZ:

drivers/net/ethernet/broadcom/bnx2x/bnx2x_main.c:bnx2x_timer() {
    ...
	if (bp->state == BNX2X_STATE_OPEN)
		bnx2x_stats_handle(bp, STATS_EVENT_UPDATE);
    ...
	mod_timer(&bp->timer, jiffies + bp->current_interval);
}

The timer re-arms after doing its work, and timer wheel granularity adds
some slack. So the refresh period can be a little longer than the sample
window, and the delta can come out as 0.

On bnxt, firmware DMAs the ring counters every 1000 ms by default:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_hwrm_stat_ctx_alloc() {
    ...
	req->update_period_ms = cpu_to_le32(bp->stats_coal_ticks / 1000);
    ...
}

bnxt_get_stats64()->bnxt_sync_ring_stats() refreshes on read only when the
stats are more than 200 ms old:

	stale = usecs_to_jiffies(bp->stats_coal_ticks / 5);
	if (time_after_eq(jiffies, bp->stats_updated_jiffies + stale)) {
		bnxt_accumulate_ring_stats(bp);

Suppose the periodic BNXT_PERIODIC_STATS_SP_EVENT accumulation in
bnxt_sp_task(), or another stats reader, ran just before the second read.
That read is then not refreshed, and the effective window becomes shorter
than the DMA period.

GenerateTraffic._wait_pkts() avoids this by retrying up to 50 short
windows. Would a similar retry, or a longer sample window, make this check
more reliable?

> +    if tx_timeout_count(ifname) != tx_timeouts:
> +        raise KsftFailEx("TX timeout after netpoll")

[Severity: Low]
How likely is this comparison to ever see a new TX timeout?

dev_watchdog() only counts a queue that is stopped and whose trans_start is
older than dev->watchdog_timeo:

net/sched/sch_generic.c:dev_watchdog() {
    ...
				if (!netif_xmit_stopped(txq))
					continue;
    ...
				if (time_after(jiffies, trans_start + dev->watchdog_timeo)) {
					timedout_ms = jiffies_to_msecs(jiffies - trans_start);
					atomic_long_inc(&txq->trans_timeout);
    ...
}

TX_WATCHDOG_WAIT = 6 assumes a 5 s watchdog. mlx5e, mlx5 rep and mana use
15 * HZ, and lantiq_etop uses 10 * HZ:

drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_build_nic_netdev() {
    ...
	netdev->watchdog_timeo    = 15 * HZ;
    ...
}

On those drivers, a stall that starts around the last netpoll poll cannot
be counted in the roughly 7 s before tx_timeout_count() is read. The comment
on the constant does say "most drivers", so this part may be intended.

GenerateTraffic also runs the iperf3 client on the remote host without
reverse mode, so the DUT is the receiver. Once the netconsole target is
deleted, the DUT sends little beyond TCP ACKs. If a masked IRQ stalls
completion processing, RX stops and no more ACKs are sent.

Could the TX ring then never fill, so the queue is never stopped and the
watchdog never counts it?

The RX rate check above still catches the masked IRQ case, so this reduces
coverage rather than giving a wrong result.

[ ... ]

> @@ -364,7 +400,10 @@ def test_netpoll(cfg: NetDrvEpEnv) -> None:
>  
>      try:
>          traffic = GenerateTraffic(cfg)
> +        tx_timeouts = tx_timeout_count(ifname)
>          do_netpoll_flush_monitored(cfg, ifname, target_name)
> +        netcons_delete_target(target_name)
> +        check_traffic_flows(ifname, tx_timeouts)

[Severity: Low]
This isn't a bug, but should the module docstring be updated to match? It
still says:

 In parallel, bpftrace is used to detect if netpoll_poll_dev() was called. If
 so, the test passes, otherwise it will be skipped.

check_traffic_flows() now runs after a netpoll_poll_dev() hit. The test can
therefore fail on the RX rate or TX timeout checks even when the poll was
hit.

The "skipped" wording was already inaccurate before this patch, because the
miss path raises KsftXfailEx.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208192840.2808568-1-joe%40dama.to
