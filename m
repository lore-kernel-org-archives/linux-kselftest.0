Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277139;
	b=VKoFQngstVx3KUrvXhP/c/Qc5XsEY8C8EOADz8FvOxP9/8LR26EldWSYuthnwEKZAAKU
	 E0SUCQb/bmtdKHcmy5H2ilFRioXoVWb7JQAPNK65Cl6JfjIMa4NaRPngDAEjAwhrfVwRt
	 9K2Zl1VHQ6gHzteO0nhjNiBeFSkDQZJJlKs6en7rGF8f7G5+gJeRZetRVV4HhwJozY/zP
	 /RSlEtOTMo7+V1LkWqkg9EvSFnB/ihBpgW3a0Q1GZyJ9UB9H/e+Q87llOypZbzsPoHO6n
	 EEz4GV58zBc1WmBQXXMqjt4Z/DdNkAESEyC/HnJP4NlRwyUW7VZM9B6ViyNbGdDRsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277139;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mmI0BWqoGDXTtkWb0rJenK/lUfBLCgSDxRjkZlSG/b4=;
	b=4WIiVmTw6jtCvI1YVSbsihlccitKjqOP7rTgsNKQxFqjcGBK+K2i5cwBamjYNNVUZAkT
	 076MZiBPMm9HTYZ8OPGQPC+eAjoSJ+C+vBpsPs7R0Zu71+ua89h/JOEcvcwhWDvb1a/Xc
	 35XWDsbGx9g7zBDSDxSPEZ4O0pyBygLeeyV52bVGwC+EooDYkhMjHR9nKDbjCmFXyymcB
	 qb4nKEWK/4T/ijg8K88496vkZIXLCY46obDDzfyq5jYV31zwCwox+ljAdARzQb+txVt98
	 /3aIUxYhF0DjtCvMv0FMy+OSRGzbHjUb/Vzq/YXqoE7cCCOR3Sgeqv+aCTYkqAk3rFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmdgnCHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF255606A6AF;
	Mon, 14 Dec 2026 19:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmdgnCHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6F21F01569;
	Mon, 14 Dec 2026 19:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277138;
	bh=mmI0BWqoGDXTtkWb0rJenK/lUfBLCgSDxRjkZlSG/b4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MmdgnCHP4oCdEBpd8IENhCFq9x28OrzhNXKnwEqlWfe0XZIppjUOKHTcPeNP5rsTg
	 SnrKl2bedgSqVnHzzPXD8Vnp2M8LmPDNE1pZZG+myTSl177o3RdHEakZVSm7ERZm6Z
	 YamSxQCIHR33v9Fw98hv5gshSFy5X26GXUcbcQZpEFhma0sRO6vm5hmpP9A1ZCF746
	 dXGxYLqLoItcoG3I8YoZAWHdhdz5QOdMBPTT8z8WtGRraBsr46BdogtOz1ZLenSlO4
	 /1Ho9rsGvgWj7A93Ay75Z44h+YcZTbBh1u3aIhyY0T+Mw/tkOOTJDTRiHS+5d8a4Mk
	 HW+8JJgibsUqQ==
Subject:
 Re: [PATCH net v5 6/8] selftests: net: add TLS offload over bond tests
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 19:38:57 +0000
Message-ID: <179727713729.3136.1802394901415977907@kernel.org>
In-Reply-To: <20261210184843.1791918-7-rjethwani@purestorage.com>
References: <20261210184843.1791918-7-rjethwani@purestorage.com>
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

- [Low] In tools/testing/selftests/drivers/net/hw/tls_hw_offload.py,
  restore_port() cancels the address-only retry too early.
- [Low] The INFLIGHT_LINK_UP helper script (embedded in
  tools/testing/selftests/drivers/net/hw/tls_hw_offload.py) can still…

--

selftests: net: add TLS offload over bond tests

This adds selftests that move the test addresses onto a single-slave
balance-xor bond, check TLS TX offload on the slave, and bounce the
slave link midway through a kTLS echo. The C helper gains -P (pause
halfway), -R (cap the RTO with TCP_RTO_MAX_MS) and -T (I/O timeout)
options. The Python side restores the port's addresses on cleanup.

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> index e720ce6547610..9f3f299937a58 100755
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py

[ ... ]

> +def restore_port(cfg, addrs, retry):
> +    """Keep an address-only retry queued until all addresses are back."""
> +    cmds = [f"ip addr replace {addr_spec(a)} dev {cfg.ifname}" +
> +            (" nodad" if a.get("nodad") else "") for a in addrs]
> +    try:
> +        ip(f"link set dev {cfg.ifname} up")
> +        for c in cmds:
> +            cmd(c)
> +        if retry is None:
> +            return
> +        retry.cancel()
> +        now = {(a["local"], a["prefixlen"]) for a in
> +               ip(f"addr show dev {cfg.ifname}", json=True)[0]["addr_info"]}
> +        lost = [a for a in addrs if (a["local"], a["prefixlen"]) not in now]
> +        if lost:
> +            raise KsftFailEx(f"Addresses not back on {cfg.ifname}: "
> +                             + ", ".join(addr_spec(a) for a in lost))

[Severity: Low]
Is the retry cancelled too early here? The docstring says the address-only
retry stays queued until all addresses are back. However, retry.cancel()
runs as soon as the ip addr replace commands return, which is before the
lost check.

setup_bond() queues the two restores like this:

    retry = defer(restore_port, cfg, addrs, None)
    defer(restore_port, cfg, addrs, retry)

The defer queue is flushed LIFO, so this verifying call runs first and
takes the retry off the queue. An address might be missing when lost is
computed, for example if it was removed again right after the replace
succeeded. In that case this raises KsftFailEx and nothing adds the
addresses back. All that is left is the NOTE with the manual commands.

Would moving retry.cancel() after the lost check match the docstring?

[ ... ]

> +# Read icsk_retransmits from /proc/net/tcp to avoid requiring CONFIG_INET_DIAG.
> +INFLIGHT_LINK_UP = """
> +import os, signal, subprocess, sys, time
> +proc_rem, base, ifname, wait_s, outage_s, carrier_s = sys.argv[1:]
> +
> +# Let kill_pending() signal the helper and its ip subprocess together.
> +os.setsid()
> +
> +def on_term(*_):
> +    # Let finally restore the link without a second SIGTERM interrupting it.
> +    signal.signal(signal.SIGTERM, signal.SIG_IGN)
> +    sys.exit("terminated")
> +
> +signal.signal(signal.SIGTERM, on_term)

[ ... ]

> +found = []
> +try:
> +    end = time.monotonic() + float(wait_s)
> +    while time.monotonic() < end:
> +        found = client_retransmits()
> +        if len(found) == 1 and found[0] > int(base):
> +            time.sleep(float(outage_s))
> +            break
> +        time.sleep(0.1)
> +finally:
> +    signal.signal(signal.SIGTERM, signal.SIG_IGN)
> +    up = subprocess.run(["ip", "link", "set", "dev", ifname, "up"])

[Severity: Low]
Can a single SIGTERM still skip the link restore here?

The try body can finish normally, either through the post-outage break or
because the wait loop ran out. If a SIGTERM is pending or arrives at that
point, Python can run on_term() after control enters finally but before
SIG_IGN takes effect. signal.signal() also checks for pending signals
before it changes the handler.

on_term() then raises SystemExit inside finally. The ip link set ... up
subprocess never runs, and the helper exits with the slave still down.

The SIGTERM comes from the failure path in run_tls_test():

    reap_pending(pending, terminate=True)
        pending.process(terminate=True, ...)
            proc.terminate()

The deferred cleanup (ip link del tlsbond0, then restore_port()) still
brings the link back up, so the effect is limited. Even so, the comment in
on_term() says finally should restore the link after a SIGTERM, and this
window still lets the restore be skipped.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
