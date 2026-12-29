Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511077;
	b=CFIMD5Uhh9IcA2FDSLxTZ1OU0efBITpm8TmMpCqTgawNnlRCwjqqvG7dito0DdeKQw9j
	 F9MsJMKoGp2mOBZbZBKpxqy7S2bNtC7woxrFFVkoxisxk8fGc6oYCV4fyyKM4bYu3ra7O
	 lgiAzICXs1ZkD8JfSUwfJb1InMbZcOKy5OA0tEiXj6vhR8oAVMwH6Jl6PBl6Luq8+mQlT
	 mvd6H202A4A/PKmGxZ45fXPthKF8KRGQzJscL13nVZO6yEfQFMxfn23IP1XX4OJfJ3wqK
	 +PZS9ALHi98+0Wlu/n5W1MSqZlXnNwidmbiZU6euTJSqWrZWjqeh4Uf4EAWRtSWKsiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511077;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rTezZGTXQ0sQ5g/5eN387IjzbKiJQGL9k2Ndejs6Wlw=;
	b=BH5B4XTKi++6Cut8zLQ8H4AuEDIp+4cGML/52iReVSGKvjDgxZychbXehXm7e71pTeWp
	 Lc4C9Lm/bAbVFulDrzyitAKDkH66n41fvQWd/J3xQC3SMSTk5DS7a/QtnFZB/QbGd5eWf
	 modyWW+pLEDCY6437CrQv3091VqBWF0VluSornzbg7TeT5/7ADm6Dkvb5rAoWpEeLRuek
	 4Rb56UvWrjZrbB2D5dupAZWMwDsIlPInVGMEZpjynJMX7sWKryudAZdDIeDUI2TLhF2Xz
	 Tntx/tF+W5aPnNhSJGHZv4USEv3F0nEWyT5KAKjyiN6MgONM3wEgSWF/agpMorPnXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vnuY5oQh;
	arc=none smtp.remote-ip=95.215.58.88
Received: from out-88.mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC07B606A335
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 02:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC07B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vnuY5oQh
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O3K0b3wGXt3xYbVDt0HqeH9OeMoeG/YlaZdBnZnC3EU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798511073; v=1; x=1799115873;
 b=vnuY5oQhw3edsodwVGGxoVUiYYpfv0+gyKF7gKpbtpuLpn+DMvVvxNd/Z3mNAN1i11521ulH
 s9hIKIf+5vhWrpxLPXZd7IlSjanenGoskahL28aG1X3tYngLiGE7V6rTbSnFCUTG4kbZBwjSoRB
 UZfApzR/7yAfwAGiu6P9czAI=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89aa404193cd6c27;
	Tue, 29 Dec 2026 02:24:33 +0000
X-Mizu-Trace-ID: 89aa404193cd6c27
X-Migadu-Flow: FLOW_OUT
Message-ID: <c32c9b95-f303-428f-aefb-99a644036747@linux.dev>
Date: Tue, 29 Dec 2026 11:24:26 +0900
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 2/2] selftests: net: add CBS link change notifier
 test
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org
References: <cover.1798346362.git.zhiqizhangg@gmail.com>
 <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/27 at 13:41 Zhiqi Zhang wrote:
> Add a CBS regression test that creates two software CBS qdiscs below
> a prio root on a TAP device, changes the advertised link speed, and
> measures the shaped throughput after NETDEV_UP and NETDEV_CHANGE.
> 
> Compare the notified rates against the rates after reapplying the same
> CBS parameters, which refreshes the cached port rate through the normal
> change path. Check that both refreshed rates are within 20% of the
> 50 Mbit/s idleslope, so a link speed change that never took effect
> cannot make the comparison pass at the old rate. Keep an unrelated CBS
> instance on a second TAP device to verify that notifier traversal skips
> other devices without changing their cached speed.
> 
> Register the standalone binary in TEST_GEN_PROGS so kselftest runs it.
> Skip only when prerequisites are missing. Probe qdisc availability
> through rtnetlink to distinguish missing kernel support from a failed
> test command; runtime errors and timeouts fail the test.
> 
> This covers the bug fixed by the previous patch, where only the newest
> CBS instance attached to a device was refreshed on link changes.
> 
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

> +static double measure(const char *dev, int tap, int band, const char *phase)
> +{
> +	struct sockaddr_ll addr = {
> +		.sll_family = AF_PACKET,
> +		.sll_protocol = htons(0x88b5),
> +	};
> +	struct sender tx = {};
> +	struct pollfd pfd = {.fd = tap, .events = POLLIN};
> +	unsigned char buffer[65536];
> +	uint64_t first = 0, last = 0;
> +	unsigned int priority = 0x10000 | band;
> +	pthread_t thread;
> +	double seconds, mbps;
> +	int n = 0;
> +	ssize_t len;
> +
> +	while (poll(&pfd, 1, 0) > 0)
> +		if (read(tap, buffer, sizeof(buffer)) < 0)
> +			fail("drain TAP");
> +	tx.fd = socket(AF_PACKET, SOCK_RAW, htons(0x88b5));
> +	if (tx.fd < 0)
> +		fail("socket");
> +	addr.sll_ifindex = if_nametoindex(dev);
> +	if (bind(tx.fd, (struct sockaddr *)&addr, sizeof(addr)))
> +		fail("bind");
> +	if (setsockopt(tx.fd, SOL_SOCKET, SO_PRIORITY, &priority, sizeof(priority)))
> +		fail("SO_PRIORITY");
> +	memset(tx.frame, band, sizeof(tx.frame));
> +	memcpy(tx.frame, "\x02\x00\x00\x00\x00\x02"
> +	       "\x02\x00\x00\x00\x00\x01\x88\xb5", 14);
> +	if (pthread_create(&thread, NULL, send_frames, &tx))
> +		fail("pthread_create");

nit: as Sashiko noted in v2, pthread_create() returns the error number
directly instead of setting errno, so fail() will print a stale errno
here.

> +static int run_scenario(bool change)
> +{
> +	double notified[2], refreshed[2], control_before, control_after;
> +	int tap, band, monitor = -1, control;
> +	const char *phase;
> +	struct utsname uts;
> +	bool pass, control_pass;
> +
> +	uname(&uts);
> +	ksft_print_msg("kernel=%s machine=%s event=%s\n",
> +		       uts.release, uts.machine,
> +		       change ? "NETDEV_CHANGE" : "NETDEV_UP");
> +	if (unshare(CLONE_NEWNET))
> +		fail("unshare");
> +	tap = open_tap(DEV);
> +	require_qdisc("prio");
> +	require_qdisc("cbs");
> +	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
> +	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
> +	if (change)
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	configure_cbs("add", 1);
> +	configure_cbs("add", 2);
> +	control = open_tap(CONTROL_DEV);
> +	CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
> +	    "duplex", "full", "autoneg", "off");
> +	CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
> +	    "handle", "10:", "cbs", "idleslope", "5000",
> +	    "sendslope", "-5000", "hicredit", "750",
> +	    "locredit", "-750", "offload", "0");
> +	control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
> +	if (change) {
> +		monitor = link_monitor();
> +		set_carrier(tap, monitor, false);
> +	}
> +	CMD("ethtool", "-s", DEV, "speed", "100", "duplex", "full", "autoneg", "off");
> +	if (change) {
> +		set_carrier(tap, monitor, true);
> +		close(monitor);
> +	} else {
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	}
> +	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
> +	for (band = 1; band <= 2; band++)
> +		notified[band - 1] = measure(DEV, tap, band, phase);
> +	control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
> +	configure_cbs("change", 1);
> +	configure_cbs("change", 2);
> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = true;
> +	for (band = 0; band < 2; band++) {
> +		/* Allow 20% scheduling jitter around the 50 Mbit/s idleslope. */
> +		bool rate_ok = refreshed[band] > 40 && refreshed[band] < 60;

This passed cleanly in my arm64 VM tests, though I agree with Sashiko's
v2 concern about timing jitter here: a 40..60 Mbit/s window over ~48 ms
(~400 hrtimer wakeups) looks tight for slow/debug CI runners (e.g.
KASAN/lockdep), especially without KSFT_MACHINE_SLOW handling. Since a
stuck 10 Mbit/s port_rate caps throughput below 9.1 Mbit/s, widening
the lower bound (e.g. > 20 Mbit/s) or handling KSFT_MACHINE_SLOW would
be safer for TEST_GEN_PROGS.

Otherwise looks good to me, thanks!
