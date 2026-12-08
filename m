Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762087;
	b=uQudH/e8Wwk04Gzt+347kGSKtDuoQHBF4Y5lXQswnUrhlXc4jk77U1Z/hSMQ0nOjSzL4
	 sahnOYWHElcGVnB/A35O3WrBkFNXr1rKmn5FsKTIBDVC2Ji53XeHuKHiE56wXOpQvaJ2n
	 ZRqb8Pmfcysr9szwHTvHuKWRKK7YnSNVhLy9+hRStZGYL+UfVSRZd86XACN/OraUc/oo4
	 O8IUMhAOYj5kJyMhjwfSelgkIHspMNo58289ldWGhsVugFAEJY+eUT0aWgT3bWtVSJttL
	 v90VDf57HXeBh60rN+OVbivEUV/ghYESwVstmQT1Iv1Y9pgLkzILC5CZ3PCZ9rGO1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762087;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JYChFZxcO+foRxiEjUDx+ioCwfFMX1XgtbF5m0jhfMY=;
	b=pGsrGIgQ7UE+H/HOGKBYlYC6Ri+ufupzWtyokuTeK20dsBefA4c5jczRKN8J5r36gkQm
	 dUwJVsTCLlg3NFrU/qoJFPNmdLPCi3mGHerR7lwq3Qu3FEJs01FxRe/nn/LeHqsvyJsjZ
	 Jla2+qcqOBKo6FAlmY7GetzIyZFKj4kwV3nXLLW8Djj5YxJ3dGaIC4J7/UYngSINCf+el
	 BJ09W7PQhYIuTx93g5j25f6s5vvpElyezNyLEEqt3sYJMzXvxyHCHC7n3l/BFZA8dRE73
	 1pEWJp1FZXz8S7b2u3JMf6cyE5/JvOfhE9akAx/duCmDMVUt0ic0aBQMRsl9ZBuubkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZimGIQ/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B05606A691;
	Tue,  8 Dec 2026 20:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZimGIQ/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920AD1F00A17;
	Tue,  8 Dec 2026 20:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762087;
	bh=JYChFZxcO+foRxiEjUDx+ioCwfFMX1XgtbF5m0jhfMY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZimGIQ/46auQ+6gqzIqc9ThclU086/pntXT2g7SN3kZwuatINlJaYA6tqMurig+MI
	 Qnr+WdViwe0osLpY6sLjf4GC46FkbpDeZ64I7fSwIqvVFyJ+6vtUZe+gxAXJETnyHs
	 WtseBdtcQxiaooMETWNI10wXTt0GU3wffzXSlSqwa9g+gGxZqEbK1FI0bUsjNy4N9P
	 d8plpbDRCtWtHGRFEBkjKUOGwaVyzENIt0dhMf1A7Mk5GpIDWw/gYUyE+rN/Gyyhj/
	 jeTJDJUhgdKZ5JdkaoRvrEccaTpuS26iQZvmQjFg2PHoql4p0wfY0vE9lJlb/hEUio
	 BgqX3qg+3SJ4Q==
Subject: Re: [PATCH net-next v2 04/11] selftests: drv-net: tc_flower_police:
 Test the policed rate and its scope
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 20:34:46 +0000
Message-ID: <179676208617.3148.9779387726913904323@kernel.org>
In-Reply-To: <20261207053305.1619757-5-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-5-mohsin.bashr@gmail.com>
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

- [Low] In tools/testing/selftests/drivers/net/hw/tc_flower_police.py,
  _iperf3() gets the iperf3 port from rand_port().
- [Low] In tools/testing/selftests/drivers/net/hw/tc_flower_police.py,
  the finally block of _iperf3() calls server.process(terminate=not…

--

selftests: drv-net: tc_flower_police: Test the policed rate and its scope

This patch adds three tests. link_baseline measures the unpoliced UDP
rate. police_rate checks that UDP sent at twice the police rate arrives
at the police rate. police_isolation checks that traffic to another
address of the device is not limited.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 1a283e8d00870..fa88014399dd8 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> +def _iperf3(cfg, dst_addr, bw_mbit):
> +    runner = Iperf3Runner(cfg, port=rand_port(), server_ip=dst_addr)

[Severity: Low]
Is the port from rand_port() guaranteed to be free for UDP here?

rand_port() defaults to stype=socket.SOCK_STREAM. That means
rand_ports() only binds an AF_INET6 TCP socket to check the port:

tools/testing/selftests/net/lib/py/utils.py:
def rand_port(stype=socket.SOCK_STREAM):
    return rand_ports(1, stype)[0]

Every _iperf3() call passes udp_mbit, so Iperf3Runner adds "-u -b ...M".
The server uses TCP on this port for the control connection. It also
binds a UDP socket on the same port number for the data stream.

If an unrelated local UDP socket already holds that port, the server's
UDP bind fails with EADDRINUSE. The test then reports
KsftFailEx("iperf3 failed: ...") or "iperf3 server: <error>" from
_rx_ivals(), and that failure has nothing to do with the policer. This
affects link_baseline, police_rate and police_isolation.

Other UDP users of this helper in the same directory pass
socket.SOCK_DGRAM (rss_flow_label.py, rss_input_xfrm.py, toeplitz.py,
uso.py, xsk.py). Here, though, iperf3 needs the port free for both TCP
and UDP, so switching to SOCK_DGRAM alone would not be enough.

The later commit "selftests: drv-net: tc_flower_police: Test multiple
policers" adds _iperf3_flows(). It calls rand_ports(len(dsts)) with the
same TCP-only default, and _iperf3() is unchanged at the end of the
series.

> +    server = runner.start_server(json=True)
> +    done = False
> +    try:
> +        runner.start_client(duration=MEASURE_SEC, omit=1,
> +                            udp_mbit=_payload_mbit(bw_mbit),
> +                            length=UDP_PAYLOAD)
> +        done = True
> +    except CmdExitFailure as ex:
> +        out = f"{ex.cmd.stderr} {ex.cmd.stdout}"
> +        raise KsftFailEx(f"iperf3 failed: {out}") from ex
> +    finally:
> +        server.process(terminate=not done, fail=False, timeout=5)

[Severity: Low]
What happens to the iperf3 server if it has not exited within 5 seconds
of the client succeeding?

When start_client() succeeds, done is True, so terminate=False.
_process_terminate() then skips terminate() and goes straight to
communicate():

tools/testing/selftests/net/lib/py/utils.py:_process_terminate() {
        if terminate:
            self.proc.terminate()
        stdout, stderr = self.proc.communicate(timeout=timeout)
        ...
}

On timeout, communicate() raises subprocess.TimeoutExpired without
killing the child. The pipes are left open and returncode is not set.

Nothing in _iperf3() catches this exception or falls back to a terminate
or kill. The "iperf3 -s -1 ... -J" server would stay running after the
test, and the deferred "ip -6 addr del" would remove the address it is
bound to. The test would show a TimeoutExpired traceback instead of a
clear failure.

The later commit "selftests: drv-net: tc_flower_police: Test multiple
policers" uses a different pattern in _iperf3_flows(). Its finally block
calls proc.process(terminate=True, ...) for any proc whose ret is still
None. Should _iperf3() do the same? It is still unchanged at the end of
the series.

> +    return _rx_mbit(server.stdout)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207053305.1619757-1-mohsin.bashr%40gmail.com
