Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133350;
	b=2W+MLXbRc2B/Kys6mgIDv0xsBKJsmjNjoe5pj4NUop6jUiexM68I7hoxrNs9VqDIDmUq
	 30oyLvn6vjCuka5T6U4KS+JZMUILkxiSqcU3zcBeE+VsA/4mly4FcySfeivDIWAADYeKe
	 pCDJJYjm7585Tae6E+mnSRlJ1qKllwZd2MhnVzKZMfFeUmghXqq7ir8eYD98ChMW5aWR/
	 jihdZxRwUezZMZQsBsKV85Hmam/oC9gCbFjz9HtYEf/39lzRjDWh76PWXh4IJsyuAnNa9
	 tc9rJZcAQpC4LEIjc21FthdL+YlPmjtNsJJZgVYutA51ATZYF9Xs+dwvnJLMbId2sdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133350;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vdprj7ipo5yLxwFeZjoof6aehYth52Uy0sbK8tkZv2E=;
	b=nxJMsBYdfkB+7amagErUnj7iTTXyPp+eK2nBULmQIU9jv/SaFhzbAsum11fiZYbZT/Xf
	 BdM1S7RAvfn+OFFlKcLtNevcVlYVImxRJeQyCiE8/YXTmfWu776Tnu4PjapbPk7Ap6pw6
	 21z5436DQavBHKnGSGMWmbCUhoAYXbOs5Jr2+bG4YR452P6Sol0NCvzJ7Wfnzh9zfNXko
	 Hj71Gpo3n/PM+aKcuO5CHnJDWZXeRhvicF1wFrX8Gemeum7X9pk8pZoUhHgivRW7Qlcgr
	 ubkUHpYXWoDbGT8vKms7vnEBLihMPKk5FkEsQNCAMdEb5wssGc7tJAJEUmudyhEjpBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmghg0Ji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92087606A336;
	Sun, 13 Dec 2026 03:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmghg0Ji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157131F00936;
	Sun, 13 Dec 2026 03:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133350;
	bh=Vdprj7ipo5yLxwFeZjoof6aehYth52Uy0sbK8tkZv2E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kmghg0Jinyi1HxZjFrmjTmaszl4EOnPWb+tYkPKJIcQafF00hwkQB9PjELR+4D6+L
	 XiXLpbRtB6uERVoP0F4Sd2hoOhPVCgwcbopao3kQk3DnEBPeK5tvmaM8XfEAfhsDO6
	 NcTnolJWJeMUxiYBPDqJ4JYi3d3+CYiGzr3xREy0+cFmu9tal4UQJ/UJmShB2mwe34
	 Ifr7877JKB/g5rqIjBFOC7OXPO89LIUTwcEpZKd0pvODMMsEzSR+xx94P0oDrj6LfO
	 hy4ObOaknh22qEjPtDXf8gBjh2DNj449mYQ+lnLCNDPlbc1aZdhqUHTubOa0OsiKUs
	 6jqNrvJ1ytmcA==
Subject:
 Re: [PATCH net v4 6/7] selftests: net: add TLS offload over bond tests
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Sun, 13 Dec 2026 03:42:28 +0000
Message-ID: <179713334861.3136.1476024836803754129@kernel.org>
In-Reply-To: <20261209030310.1207320-7-rjethwani@purestorage.com>
References: <20261209030310.1207320-7-rjethwani@purestorage.com>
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

- [Low] This commit's message and the companion fix's message describe
  different failures for the same test.
- [Low] The README's "Dedicated NETIF" section lists what NETIF must
  satisfy and says "The tests skip when they can see the port does not…
- [Low] The new README "Dedicated NETIF" section says LOCAL_V4 and
  LOCAL_V6 must be "added plainly (prefix length and, for IPv4,…
- [Low] In main() of tls_hw_offload.c, the new client-only checks run
  before the `if (is_server)` block, which is meant to ignore -P and -R…
- [Low] The INFLIGHT_LINK_UP background helper says it will "Bring the
  slave back however polling ends", but a SIGTERM can still leave the…

--

selftests: net: add TLS offload over bond tests

This adds bond cases to tls_hw_offload.py. They run the kTLS echo test
over a single-slave balance-xor bond and bounce the slave midway through
the echo to exercise the TX software fallback. The C helper gains -P,
-T and -R options, and the README documents what a dedicated NETIF
must satisfy.

> Without "tls: device: keep tls_sw_fallback() from encrypting its own
> output", the fallback encrypts the same data at both the bond and the
> slave. The in-flight case then makes the peer fail decryption with
> EBADMSG, and the idle case returns an echo that differs from what the
> client sent.

[Severity: Low]
Does this match the commit message of the fix it refers to? That message
says that on two mlx5 hosts, "both the idle and in-flight bond bounce
tests returned a mismatched echo without the fix".

If the peer fails decryption with EBADMSG, the server aborts the
connection and no echo comes back to mismatch. So the two messages
can't both be describing the in-flight case.

Could one of them be corrected? Or could both say that the in-flight
symptom can vary?

> diff --git a/tools/testing/selftests/drivers/net/README.rst b/tools/testing/selftests/drivers/net/README.rst
> index 3fe49bce4f3a5..eb1921a77d3eb 100644
> --- a/tools/testing/selftests/drivers/net/README.rst
> +++ b/tools/testing/selftests/drivers/net/README.rst
> @@ -79,6 +79,29 @@ expect the addresses to work immediately afterwards. IPv6 needs help::
>  Without those the address is flushed when the link goes down, or spends
>  a second unusable while waiting for DAD to finish.
>  
> +Dedicated NETIF
> +~~~~~~~~~~~~~~~
> +
> +Some tests, such as the bond cases of ``hw/tls_hw_offload.py``, move
> +``LOCAL_V4`` and ``LOCAL_V6`` off ``NETIF`` and put them back afterwards.
> +They need ``NETIF`` to be a port dedicated to testing:
> +
> +- its only global addresses are ``LOCAL_V4`` and ``LOCAL_V6``, added
> +  plainly (prefix length and, for IPv4, broadcast only) and permanent;

[Severity: Low]
Doesn't this conflict with the section just above it? That section tells
users to add LOCAL_V6 with nodad:

  ip -6 address add 2001:db8:1::1/64 dev eth0 nodad

The code accepts nodad as well. SIMPLE_ADDR_KEYS in tls_hw_offload.py
includes "nodad", so declared_addrs() does not skip such an address, and
restore_port() re-adds it with nodad.

Should this line say that nodad is allowed for IPv6?

> +- no route uses it other than those the kernel adds for its addresses;
> +- the remote endpoint is directly connected, on the prefix of those
> +  addresses;
> +- its only other IPv6 address is the link-local the kernel generates in
> +  its current ``addr_gen_mode``;
> +- no device is stacked on it, in this or any other network namespace.
> +
> +Afterwards only ``LOCAL_V4`` and ``LOCAL_V6`` are put back, as they
> +were, and the remote endpoint is checked to be reachable from each of
> +them through ``NETIF`` again. The tests skip when they can see the port
> +does not meet these requirements, but they can only look in their own
> +network namespace: devices stacked on ``NETIF`` in another one go
> +unnoticed.

[Severity: Low]
Is the list above complete? The code also skips on conditions it doesn't
mention:

- require_dedicated_port() skips when a route through another device
  uses LOCAL_V4 or LOCAL_V6 as prefsrc.
- require_dedicated_port() skips when NETIF has permanent or proxy
  neighbour entries.
- require_dedicated_port() skips when NETIF has nexthop objects.
- require_no_esp_offload() skips when esp-hw-offload is active and NETIF
  has offloaded XFRM state or policy.
- setup_bond() skips when the remote host has any nexthop object:

    if ip("nexthop show", json=True, host=cfg.remote):
        raise KsftSkipEx("The peer has nexthop objects, ...

The last one is a requirement on the peer. It isn't mentioned in the
README or in the commit message.

A NETIF set up exactly as described here can still hit these skips.
Could the list be extended to cover them?

[ ... ]

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> index 5b3887f32b689..9e72364c11c83 100644
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c

[ ... ]

> @@ -865,6 +933,16 @@ int main(int argc, char *argv[])
>  		return 1;
>  	}
>  
> +	if (pause_mid && (test_record_type || num_iterations < 2)) {
> +		printf("ERROR: -P needs echo mode and -n >= 2\n");
> +		return 1;
> +	}
> +
> +	if (cap_rto && !pause_mid) {
> +		printf("ERROR: -R needs -P\n");
> +		return 1;
> +	}
> +
>  	if (test_record_type && random_size_max) {
>  		printf("ERROR: -t cannot be combined with -r\n");
>  		return 1;
> @@ -879,6 +957,14 @@ int main(int argc, char *argv[])
>  			printf("warning: -r is ignored in server mode\n");
>  			random_size_max = 0;
>  		}
> +		if (pause_mid) {
> +			printf("warning: -P is ignored in server mode\n");
> +			pause_mid = 0;
> +		}
> +		if (cap_rto) {
> +			printf("warning: -R is ignored in server mode\n");
> +			cap_rto = 0;
> +		}
>  	} else {

[Severity: Low]
The client-only checks for -P and -R in main() run before the is_server
block. Does that mean these server-mode warnings are mostly never
printed?

For example, "server -R" exits with "-R needs -P" instead of printing
"warning: -R is ignored in server mode". Also, "server -P -t 21" and
"server -P -n 1" exit with an error, even though -P is client-only. The
-R warning only shows up when both -P and -R are given.

run_tls_test() never passes -P or -R to the server, so only manual use
of the helper is affected. Could the checks move into the client
branch?

[ ... ]

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> index e720ce6547610..54ba0868e90c1 100755
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py

[ ... ]

> @@ -305,6 +382,574 @@ def test_tls_offload_record_type(cfg, record_type):

[ ... ]

> +# Lead a process group, so that kill_pending() can kill the ip command
> +# with us. Out of the test's, Ctrl-C and the runner's SIGTERM no longer
> +# reach us, but we bring the link up and exit on our own within wait_s,
> +# outage_s and carrier_s.
> +os.setsid()
> +
> +def on_term(*_):
> +    # Unwind, so that the finally clause below runs; only once.
> +    signal.signal(signal.SIGTERM, signal.SIG_IGN)
> +    sys.exit("terminated")
> +
> +signal.signal(signal.SIGTERM, on_term)

[ ... ]

> +found = []
> +# Bring the slave back however polling ends.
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
Can a SIGTERM still leave the slave down here, despite the "however
polling ends" comment?

Suppose the signal arrives after the try body's last signal check, for
example right after the final time.sleep() returns. The Python handler
is then still pending when the finally clause starts. CPython runs
pending handlers when signal.signal() is called, so the first statement
of the finally clause runs on_term() first. Its SystemExit leaves the
finally clause, and subprocess.run() never brings the link up.

There is a second window. A SIGTERM that arrives before
signal.signal(signal.SIGTERM, on_term) is installed, during interpreter
startup or os.setsid(), kills the helper by the default action. No
finally clause runs in that case.

reap_pending(pending, terminate=True) sends this SIGTERM on the failure
and interrupt paths of run_tls_test(). Those are exactly the paths where
bounce_inflight() has left the slave down.

The deferred restore_port() still runs "ip link set dev NETIF up"
afterwards, so the effect is limited to the rest of the failing case.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030310.1207320-1-rjethwani%40purestorage.com
