Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795388;
	b=SjyWvYkKxrvEiCqsa1t39aTk4FSuDDJihM5Rxa3MX6a56hl4Gl7xhjy8MfzflFTatb/s
	 xBy/O+IvsmJZX3vkl4XxC8x+/nEsWrYgTsn/bawmpKXJW/nnMkSU5oLH2+jatFwSob2lA
	 WR+6rzCydqrHIm5cGfesu4wifpCDDO00RBwHjfgXqbN0sISt951Guhpg/SEaUUvRUDOQI
	 HOIM1RXwMK59Jp4C/CP1L9JhvwG7+MkMzDDXJ+MbhtkLhADPUfV+O0Ic+i0vYH8R/f4hk
	 dthBifKpSYnfEef+cHI1fXs/2yBieGAUL0VHFcBCFhvr2B9v+wBRBUg8yAjR2TBsK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795388;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K3BycrueOXqscIEPkOlvCOzOuJTIf7VL7jaLCQTDQBM=;
	b=ZqvE1ghDy5sP3kVOUm+nm6UfnDzbxpQIfr7fxMc8etixydXy/YNnEvOrJJ4mzpgVI6s4
	 pT0NkG8rv9xWEMjdAukMIDo1qpKvIshbxGO/Eu+1QyHnGEO34t8CDGqfVlgFzdbEN9E9T
	 t94KeGguUTC5GjiginzAd3x8lmmarYhLvUzNad/QSTZQcGcpACoIlDgu40i06fXcrgulc
	 qvZayBID1adV1dH2ric6be80qftLDCHVBGiQjp0tBBT0Hwug430SjPw5FXFIE9QjDkkAV
	 L+TnS6Khgybb0TxTRz1XTzytXqmOIueXUa50ohqDSYjwuCA5tsGnV0MJoxViujoWODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e76ZACwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A912606A334;
	Wed,  9 Dec 2026 05:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e76ZACwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A710C1F0092B;
	Wed,  9 Dec 2026 05:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796795387;
	bh=K3BycrueOXqscIEPkOlvCOzOuJTIf7VL7jaLCQTDQBM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e76ZACwSIOR6poUvygLBqhRPEutTc6aO2V6MsYVt2iCAkKDjrt+s4QinRtzfJatw+
	 BWjcXLJDBxwAThsa21CLEeUkfMveODKoFS2toHQ2p6sZjCGUKmldQoG7gfaD6QAE6Z
	 qehKLu3ckEW5fRjAm+wlujfXAphPMcopRL/Ch6UKDAXY5o3YOHHF54tXIQNHOluWAD
	 3DHLNR164G+EHeDWbXC0R4WvzbPQ1IRmKsn70TmBBiVTUk3DBqaTyDz3mWvCSu2YNf
	 9iLGKqqI/WLS6OLkUCDsdc0nrN6/4KKU1aLpKwZfyCHbOP487xC+vDkjbYUDKs4mP1
	 mfi1FlVlzye2A==
Subject:
 Re: [PATCH net-next v4 2/2] selftests: net: add tcp_bound_dev_listener test
From: netdev-bot+sashiko@kernel.org
To: kalash@nexthop.ai
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, dsahern@kernel.org,
 idosch@nvidia.com, ncardwell@google.com, kuniyu@google.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 09 Dec 2026 05:49:46 +0000
Message-ID: <179679538619.3148.10152594232175462800@kernel.org>
In-Reply-To: <20261204-tcp-l3mdev-exempt-ports-v4-2-b2d4465a937c@nexthop.ai>
References: <20261204-tcp-l3mdev-exempt-ports-v4-2-b2d4465a937c@nexthop.ai>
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

- [Medium] The commit message and the vrf_bound_after_listen() test in
  tools/testing/selftests/net/tcp_bound_dev_listener.sh claim more…
- [Low] The IPv6 run of vrf_bound_after_listen() in
  tools/testing/selftests/net/tcp_bound_dev_listener.sh does not…
- [Low] The new nettest usage text says '--bind-after-listen: bind the
  server socket to the -I device after listen() instead of before…

--

selftests: net: add tcp_bound_dev_listener test

This adds a selftest that checks a TCP listener bound to a VRF, a VRF
slave or an ingress device takes the connections ahead of an unbound
SO_REUSEPORT listener on the same port, for IPv4 and IPv6. It also adds a
--bind-after-listen option to nettest, which binds the listener to the
device with SO_BINDTODEVICE after listen().

> diff --git a/tools/testing/selftests/net/nettest.c b/tools/testing/selftests/net/nettest.c
> index 1f5227f3d64d6..a3145d0679990 100644
> --- a/tools/testing/selftests/net/nettest.c
> +++ b/tools/testing/selftests/net/nettest.c

[ ... ]

> @@ -1507,7 +1508,8 @@ static int lsock_init(struct sock_args *args)
>  	if (args->server_dontroute && set_dontroute(sd) != 0)
>  		goto err;
>  
> -	if (args->dev && bind_to_device(sd, args->dev) != 0)
> +	if (args->dev && !args->bind_after_listen &&
> +	    bind_to_device(sd, args->dev) != 0)
>  		goto err;
>  	else if (args->use_setsockopt &&
>  		 set_unicast_if(sd, args->ifindex, args->version))
> @@ -1527,6 +1529,10 @@ static int lsock_init(struct sock_args *args)
>  		goto err;
>  	}
>  
> +	if (args->dev && args->bind_after_listen &&
> +	    bind_to_device(sd, args->dev) != 0)
> +		goto err;
> +

[Severity: Low]
Does -b together with --bind-after-listen leave the socket with no device
binding at all? lsock_init() now skips the SO_BINDTODEVICE before bind(),
and the bind-test-only exit comes before this new call:

	if (args->bind_test_only)
		goto out;

So "-b -I dev --bind-after-listen" ends up acting like "-b" without -I,
and nettest gives no warning.

The new usage text says "bind the server socket to the -I device after
listen() instead of before bind()". That is also not true for two other
combinations.

With -D, a datagram server never calls listen(), so this call simply runs
after bind().

With -g, do_server() goes to msock_server() instead. msock_server() binds
the device before bind() and never reads bind_after_listen:

	if (args->dev && bind_to_device(sd, args->dev) != 0)
		goto out_err;

None of the new tests use these combinations. Could nettest reject them,
or could the help text say where the option applies?

[ ... ]

> diff --git a/tools/testing/selftests/net/tcp_bound_dev_listener.sh b/tools/testing/selftests/net/tcp_bound_dev_listener.sh
> new file mode 100755
> index 0000000000000..3d155109e3a97
> --- /dev/null
> +++ b/tools/testing/selftests/net/tcp_bound_dev_listener.sh

[ ... ]

> +# A listener that is bound to the VRF only after listen() must be preferred
> +# too. It is started first, and bound before the unbound listener starts,
> +# so that the two are not in the same reuseport group.
> +vrf_bound_after_listen()
> +{
> +	local ver pid_bound pid_unbound
> +
> +	for ver in 4 6; do
> +		RET=0
> +
> +		pid_unbound=
> +		start_server "$ver" "$VRF" --bind-after-listen
> +		pid_bound=$!
> +		if slowwait 2 listener_bound_to "$VRF"; then
> +			start_server "$ver" unbound
> +			pid_unbound=$!
> +		fi

[Severity: Medium]
The commit message says the test covers "both listener creation orders,
for IPv4 and IPv6". It then says, with no qualification, that "a listener
bound to the VRF with SO_BINDTODEVICE only after listen() also wins".

vrf_bound_after_listen() only tests one order: the late-bound listener
starts first. The comment above explains that this keeps the two sockets
out of the same reuseport group.

What happens in the other order? Say the unbound listener U is already
listening. A second listener B then calls listen() while its
sk_bound_dev_if is still 0, so inet_reuseport_add_sock() puts B in U's
group:

net/ipv4/inet_hashtables.c:inet_reuseport_add_sock() {
    ...
		    sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
    ...
}

When B later calls SO_BINDTODEVICE, sock_bindtoindex_locked() only
changes the bound count:

net/core/sock.c:sock_bindtoindex_locked() {
    ...
	if (IS_ENABLED(CONFIG_INET) && sk_is_tcp(sk) &&
	    !sk->sk_bound_dev_if != !ifindex)
		inet_listen_bound_change(sk, ifindex ? 1 : -1);
    ...
}

B is never detached from the reuseport group, and TCP has no
sk_prot->rehash. The lookup then returns the reuseport pick from the
mixed {U, B} group:

net/ipv4/inet_hashtables.c:inet_lhash2_lookup() {
    ...
			if (result && (bound || !READ_ONCE(ilb2->bound)))
				return result;
    ...
}

For a VRF connection, in either bucket order, U can get the connection.

For a default-VRF connection with the IPv4 bucket order [B, U], B scores
-1 and U scores higher. U's reuseport pick over {U, B} can be B. Because
ilb2->bound is non-zero the loop keeps scanning, finds nothing better and
returns B. The VRF-bound socket then accepts a default-VRF connection.

That would contradict "one bound to the VRF never does" in this commit
message. It would also contradict the vrf.rst text added in this series,
which says the VRF-bound socket is selected "also when the sockets use
SO_REUSEPORT". The parent commit "tcp: prefer a device-bound listener over
an unbound SO_REUSEPORT one" says "An unbound and a device-bound listener
are never in the same reuseport group", and that does not hold once
SO_BINDTODEVICE is used after listen().

Could the commit message mention this ordering limit? Alternatively,
should the kernel side handle a listener whose device binding changes
while it is in a reuseport group?

[Severity: Low]
Is the IPv6 run of this subtest actually testing the bind-after-listen
bound count update?

inet_hash() adds AF_INET6 reuseport listeners at the tail of the bucket:

net/ipv4/inet_hashtables.c:inet_hash() {
    ...
	if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
		sk->sk_family == AF_INET6)
		__sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
	else
		__sk_nulls_add_node_rcu(sk, &ilb2->nulls_head);
    ...
}

The --bind-after-listen listener B always starts first, so for ver=6 the
bucket order is [B, U]. inet6_lhash2_lookup() visits B first. B is bound
and matches through sdif. Its single-socket reuseport group returns B,
and this check returns before ilb2->bound is ever read:

	if (result && (bound || !READ_ONCE(ilb2->bound)))
		return result;

So the IPv6 subtest would still pass if inet_listen_bound_change() never
updated the count. It would also pass on a kernel without the parent fix,
because the old code returned the first matching group, which is B.

Only the IPv4 run, with head insertion giving [U, B], checks that
bookkeeping. Would it help to also run the IPv6 case with the unbound
listener started first, or to change the subtest label for IPv6?

> +		if [ -z "$pid_unbound" ] || ! wait_listeners 2; then
> +			check_err 1 "listeners did not start"
> +			stop_server "$pid_bound"
> +			[ -n "$pid_unbound" ] && stop_server "$pid_unbound"
> +			log_test "IPv$ver: VRF conn, $VRF bound after listen"
> +			continue
> +		fi

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c%40nexthop.ai
