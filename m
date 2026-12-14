Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277142;
	b=ySAuZXmPfm79pWNdiL2ouNYtOdVsivBS1H8eCletZdCFi8ftvtYMOc7OsdIKs8hySbvJ
	 CM2xqSRbfBDH+ROhuj51Pe/nzu4I26HS10aYCr6PVILRBcdV4x1dNTocMjL4ZQrY7GVG8
	 V41yzcqTwOyw2HO6etKHua0+y+umkXJk0SW+UuHwLjYBH2dVgqqEv/wsMrYOY1DXkAC6S
	 cvxFKkv/1hgQhkyOS1DJqeMX1SXj75GDu6ul42X7LbU12V0giWr6+jUIlV9IyRT8nq7wD
	 bUofYnoWjwZU8DtSLFKu2HM4cO8rO9lYEPqir5kVh5llXQJF7NWudu1jVPV5OaC+b0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277142;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rB0DgwBm8nP8ALK0+p8MqJw1+Z0K/RO3h82XLis+zCE=;
	b=mZk6GTQlOMhKSXHWdBIyneyGA3ZZbTs/MIuZ2+3ARFMnbcK1lul/UncO0WZAM5p/07q3
	 vZYit38ruJWNpy1p+9mFVAZypEWTZPm8v1PAa5BCR0qFlOulM8pOjCZMuwZOXkLUg86aI
	 vxgJCUB4Z7t+71HFhkasuWF1NiLlszjsAi8zfrhpgHWNdeK0kxNJYcUlo+8QihYjOHRHY
	 33R58ljecs7AU/4/c0uRmysf3ZZCaUY/S3Ot3G+GYnfQmzW7U1higekKVui7B9pfwDR/i
	 Tx88D7MU2yuw3fWxegKPzpfnS4+R3U9kQhOXYt79WLi0HTGmUhzDsLCYctXEEEc8A8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDZ4wj2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8C160A2602;
	Mon, 14 Dec 2026 19:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDZ4wj2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE061F01573;
	Mon, 14 Dec 2026 19:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277142;
	bh=rB0DgwBm8nP8ALK0+p8MqJw1+Z0K/RO3h82XLis+zCE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LDZ4wj2H9rr1SgvMHkztIZAh9odRsqcIDd/bT2C0/GXn0dN6VMIBtrHmZKnBWfiNs
	 r6XM840IQKvdf/tTCM9kqbD6ZwwDlN7dCpqLFU/uVZA4p2hbKfBi4NNb6djLaA3804
	 3PTwvkJiBO8r4W1k9vgCsCKFxQBZ74KMn0iJVjIHcQMoFbaHoVKGZdLnrjcSScppTr
	 Zczp9Xh0DV7O09/ZnNzmBUijisHZt6aSY4lC/iiSlh0QI0GiqV90WDNhekGCgu4zoH
	 6/R61/LKL/aUpScv4y77OWou5ytjb1Qh9DepHnVglQbwu3kRBW74lteIoLUhhYmWok
	 w71bPgDo1oEmQ==
Subject: Re: [PATCH net v5 8/8] selftests: net: test TLS_TX racing with a
 blocked send()
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 19:39:00 +0000
Message-ID: <179727714067.3136.7296911306660721006@kernel.org>
In-Reply-To: <20261210184843.1791918-9-rjethwani@purestorage.com>
References: <20261210184843.1791918-9-rjethwani@purestorage.com>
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

- [Medium] run_send_race_checked() in
  tools/testing/selftests/drivers/net/hw/tls_hw_offload.py decides…
- [Medium] selftests: net: tx_tls_encrypted_packets check fails on async-
  resync NICs
- [Low] The test assumes one tcp_sendmsg() call stays in progress from
  the moment it blocks, through the TLS_TX install, until the whole…

--

selftests: net: test TLS_TX racing with a blocked send()

This patch adds a -L mode to tls_hw_offload. In that mode TLS_TX is
installed on a corked socket while a plaintext send() is blocked. The peer
then checks the plaintext and decrypts the TLS data that follows. The
Python harness runs the case five times and retries attempts where the
server reports that the race could not be set up.

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> index 7c9bc477fc993..51e1004c96ddf 100644
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c

[ ... ]

> @@ -724,6 +763,310 @@ static int test_pending_record(int is_server)
>  	return test_result;
>  }
>  
> +struct race_sender {
> +	int fd;
> +	const char *buf;
> +	int ret;
> +	int entered;
> +	int done;
> +};
> +
> +static void *race_send(void *arg)
> +{
> +	struct race_sender *s = arg;
> +
> +	__atomic_store_n(&s->entered, 1, __ATOMIC_RELEASE);
> +	s->ret = send_all(s->fd, s->buf, RACE_PLAIN_LEN);

[Severity: Low]
Can the rest of the plaintext go out encrypted here?

The test assumes one send() call stays blocked from before
install_tls_key(s.fd, TLS_TX, ...) until the whole 1 MiB has been queued.
However, send_all() loops on short counts:

send_all() {
    while (sent < len) {
        ret = send(fd, buf + sent, len - sent, 0);
        ...
        sent += ret;
    }
}

set_io_timeouts() sets SO_SNDTIMEO on s.fd. That single timeout budget
covers every wait inside the blocked tcp_sendmsg() call.
race_wait_blocked() uses at least about 0.6s of it, and can use up to 5s.

Suppose the budget runs out after TLS_TX is installed but before the
plaintext has drained. send() then returns a short count, and send_all()
sends the remainder through the kTLS sendmsg path.

race_server() would then fail with "plaintext mismatch" from
race_recv_expect(). run_send_race_checked() treats that as a TLS failure,
not as a setup miss.

With the default 8s timeout this needs a badly stalled host. However,
main() does not reject -T together with -L, and a small -T (1..4s) makes
the window much wider.

A small -T can also make the timeout fire during race_wait_blocked(). In
that case neither the entered flag nor the stable SIOCOUTQ check can tell
whether the thread is blocked in the kernel or sitting between send()
calls when TLS_TX is installed.

Would it work to issue a single send() in race_send() and treat a short
count as a precondition miss? Alternatively, -T could be rejected when -L
is given.

> +	__atomic_store_n(&s->done, 1, __ATOMIC_RELEASE);
> +	return NULL;
> +}

[ ... ]

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> index 75e269effe791..8423b30f2636a 100755
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> @@ -369,6 +369,71 @@ def test_tls_offload_record_type(cfg, record_type):

[ ... ]

> +def run_send_race_checked(cfg, run):
> +    """Retry setup failures, not TLS failures."""
> +    for attempt in range(1, RACE_ATTEMPTS + 1):
> +        client, server = run_send_race(cfg)
> +        if client.ret == 0 and server.ret == 0:
> +            return
> +        if server.ret == RACE_EXIT_PRECOND:
> +            ksft_pr(f"run {run} attempt {attempt}: race not set up, "
> +                    f"retrying")
> +            ksft_pr(client)
> +            continue

[Severity: Medium]
Should client.ret also be checked before an attempt is treated as a setup
miss?

On the server, race_server() waits for GO with stall_ok set:

race_server()
    test_result = race_ctl_expect(ctl, RACE_CTL_GO, 1);

race_ctl_expect() turns any EOF or timeout on the control socket into the
precondition status:

    if (stall_ok) {
        printf("PRECONDITION: no go-ahead from the client: %s\n", why);
        return RACE_EXIT_PRECOND;
    }

Several hard failures in race_client() happen before GO. Each of them
jumps to the out label without sending RACE_CTL_ABORT:

  - setup_tls_ulp(s.fd)
  - race_set_cork()
  - pthread_create()
  - SIOCOUTQ inside race_wait_blocked()

The most relevant one is TLS_TX installation failing while the send() is
blocked:

race_client()
    if (install_tls_key(s.fd, TLS_TX, cipher_type) < 0 ||
        race_ctl_send(ctl, RACE_CTL_GO) < 0)
        goto out;

The out label closes ctl and the client exits 1. The server sees EOF and
exits 2, so this loop retries. A client killed by a signal ends up the
same way.

There is a second path. race_wait_blocked() returns 1 whenever s->done is
set, and that includes the case where send_all() failed:

    if (stable < 5 || __atomic_load_n(&s->done, __ATOMIC_ACQUIRE))
        return 1;

race_client() then prints "plaintext send() did not block" and sends
ABORT. The server again exits with the precondition status.

As a result, an intermittent setsockopt(SOL_TLS, TLS_TX) failure during a
blocked send() gets retried until a clean attempt passes, even though that
is the behaviour under test. It is only reported after three failures in
a row, and then as "TLS not tested" rather than as a TLS failure.

Would it be better to retry only when client.ret is also
RACE_EXIT_PRECOND? race_wait_blocked() could also report a failed
send_all() as an error instead of "did not block".

> +        raise KsftFailEx(f"run {run} failed\n{client}\n{server}")
> +    raise KsftFailEx(f"run {run}: send() race not set up in "
> +                     f"{RACE_ATTEMPTS} attempts, TLS not tested\n{client}\n"
> +                     f"{server}")

[ ... ]

> @@ -369,6 +369,71 @@ def test_tls_offload_record_type(cfg, record_type):
>      run_tls_test(cfg, record_type=record_type)
>  
>  
> +# This server exit status means no TLS data was checked.
> +RACE_EXIT_PRECOND = 2
> +RACE_ATTEMPTS = 3
> +# Even a valid setup can miss the race.
> +RACE_RUNS = 5
> +
> +
> +def run_send_race(cfg):
> +    """Collect both helpers even if one fails."""
> +    port = rand_port()
> +    with bkg(f"{cfg.bin_remote} server -L -p {port} -4", host=cfg.remote,
> +             exit_wait=True, fail=False) as server:
> +        wait_port_listen(port, host=cfg.remote)
> +        client = cmd(f"{cfg.bin_local} client -L "
> +                     f"-s {cfg.remote_addr_v['4']} -p {port} -4",
> +                     fail=False)
> +    return client, server
> +
> +
> +def run_send_race_checked(cfg, run):
> +    """Retry setup failures, not TLS failures."""
> +    for attempt in range(1, RACE_ATTEMPTS + 1):
> +        client, server = run_send_race(cfg)
> +        if client.ret == 0 and server.ret == 0:
> +            return
> +        if server.ret == RACE_EXIT_PRECOND:
> +            ksft_pr(f"run {run} attempt {attempt}: race not set up, "
> +                    f"retrying")
> +            ksft_pr(client)
> +            continue
> +        raise KsftFailEx(f"run {run} failed\n{client}\n{server}")
> +    raise KsftFailEx(f"run {run}: send() race not set up in "
> +                     f"{RACE_ATTEMPTS} attempts, TLS not tested\n{client}\n"
> +                     f"{server}")
> +
> +
> +def test_tls_offload_tx_send_race(cfg):
> +    """A racing plaintext send must not leave TLS records on an unmarked skb."""
> +    require_tls_setup(cfg)
> +    if 'Tx' not in cfg.tls_hw_directions:
> +        raise KsftSkipEx("send() race requires DUT TLS TX offload")
> +    cfg.require_ipver("4")
> +
> +    stats_before_local = read_tls_stats()
> +    stats_before_remote = read_tls_stats(host=cfg.remote)
> +    nic_before = read_nic_stats(cfg)
> +
> +    for run in range(1, RACE_RUNS + 1):
> +        run_send_race_checked(cfg, run)
> +
> +    cfg.wait_hw_stats_settle()
> +    stats_after_local = read_tls_stats()
> +    stats_after_remote = read_tls_stats(host=cfg.remote)
> +    nic_after = read_nic_stats(cfg)
> +
> +    check_path(stats_before_local, stats_after_local, 'Tx', 'DUT',
> +               require_hw=True)
> +    check_hw_crypto(cfg, nic_before, nic_after, ('Tx',))
> +    check_path(stats_before_remote, stats_after_remote, 'Rx', 'Peer',
> +               require_hw=False)
> +    ksft_eq(stat_diff(stats_before_remote, stats_after_remote,
> +                      'TlsDecryptError'), 0,
> +            comment="Peer: TlsDecryptError expected 0")
> +
> +
>  PENDING_KILL_WAIT_S = 5
>  
>  

[Severity: Medium]
Does this check hold on NICs that resync TX asynchronously?

In race_client(), TLS_TX is installed while the plaintext send() is
still blocked. tls_set_device_offload() therefore passes tls_dev_add()
a start_offload_tcp_sn taken from the current write_seq, which falls
in the middle of the plaintext. The rest of the 1 MiB plaintext is
queued after that point. Those skbs are not marked decrypted, so the
driver never advances past start_offload_tcp_sn. The first TLS skb
then does not start at the sequence number the driver expects.

nfp and funeth both initialise next_seq to start_offload_tcp_sn. When
nfp_net_tls_tx() or fun_tls_tx() sees an skb with a different seq,
the driver does three things:

  - encrypts the skb in software with tls_encrypt_skb()
  - bumps its fallback counter instead of tx_tls_encrypted_packets
  - calls tls_offload_tx_resync_request()

The remaining segments of that record see the resync pending and also
take the fallback path.

The resync itself only runs from tls_push_record(), when the next
record is pushed and TLS_TX_SYNC_SCHED is set. race_client() sends a
single RACE_TLS_LEN (16384 byte) record, uncorks and waits for EOF.
No further record is pushed, so tls_device_resync_tx() never runs.

On these drivers tx_tls_encrypted_packets would stay at 0 across all
five runs. check_hw_crypto(cfg, nic_before, nic_after, ('Tx',)) would
then fail on hardware that is behaving correctly. Both drivers expose
that counter, so the test does not skip on them.

Would sending a second TLS record after the uncork be enough to drive
the resync and get some packets encrypted in hardware? Or should the
NIC counter check be relaxed for this case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
