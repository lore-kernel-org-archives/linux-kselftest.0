Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795386;
	b=VatcJUsRTA9meALL2KCF6TSIvDdwoQuNn7vExmNGTcbWG7kQXVmouGBc/ynL1PcPunly
	 tRxDsiTy/DT/2qZHtJ95KDzZYooT8wM2ca6emEBNbshyFaru8+FTfCOcG+zEN+tPZ1Uqp
	 g3sQwE/Pqwgy0wig/wF8VRrOp+6YZ7NLirkBD/oe4h9ZKBjM8XOTcorXXei9xcQbGELoD
	 5olabg0iphgkq2IW1iok4I27mmDmjgcShIx5w4a/Gey8rRIdkD7GqHSlwKqS5ZAS67GJE
	 UFEqvnqUyo4CTqWs1z0E4YCN7ZZJzMIzs9VkvYBs9Ak4O2ZGaQw6ghivhA6Z4YwJ+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795386;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E7pgaX49MVZ4ygcu83+GAzj7PCndmah8zUL2utBlRHQ=;
	b=gjxDKGMtmlFbvzUBFgYw+NAdaIw69n0wp9iTXGZEn0wZtbYgZeIkIrxdSnuPB0+HvoxA
	 e3hPJMPtch1IvFdqiiApUdiHn+Y5on20DA8okL9A5Hnr4MlLdczrS58+3/JZdHtdQ6BhI
	 ESGIAafX4mf/WcZPuxCWerAznIkov74qM1vwOcHqvq0HSHeFODT+idk3fAEvWzGp/ETcF
	 nCsp9m4/XbLaluxPFHUanAQnzjyeD9YgbCoIv+YAO8TGKr6CU5JVdd+ecVHNPm72K3dYH
	 tw0L9r7w0IAdom4ovir70dQ3ndaXrnB11j4HTUymYMP/ooAT6gGC7jP3B+XojlD6zTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myTfcEpR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C799606A31D;
	Wed,  9 Dec 2026 05:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myTfcEpR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5041F0092B;
	Wed,  9 Dec 2026 05:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796795386;
	bh=E7pgaX49MVZ4ygcu83+GAzj7PCndmah8zUL2utBlRHQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=myTfcEpROgEfn3bDwGIg4e7bsrwNnO5aad4CgK9RQgs4A5H3oI63LpJ3dUUfMzuzT
	 3sj43eOJLSnFY6G3x42MZUAIX0dLz5HZS8GGLUAc1IvXF1s5cdNqTBafRdPwk/waTF
	 rFUMF+Gh09N8ikYQezBAuTDkEpcYY8GdyEV/rWXBuqnHIQRYJQJdVKI96LrvRouj34
	 TAjkBRXBxGW7FN+BiCK/hq02iuE/qgFzPeGo5msrSnghvwM0KQxiGtVxabMHCihzSn
	 Z0RvakLKxkPpY+TDhKiuObs7XWzmu4epPWG/hddI6LtyWCHuGIvEIHceErMcIZNaQ7
	 v9oIBfzEeRSLQ==
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
From: netdev-bot+sashiko@kernel.org
To: kalash@nexthop.ai
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, dsahern@kernel.org,
 idosch@nvidia.com, ncardwell@google.com, kuniyu@google.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 09 Dec 2026 05:49:44 +0000
Message-ID: <179679538438.3148.7858949740198402960@kernel.org>
In-Reply-To: <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
References: <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] When a listener changes device after listen(), the patch keeps
  it in a reuseport group whose other members have a different device…
- [Medium] A cgroup BPF program can write sk_bound_dev_if directly and
  bypass the new ilb2->bound accounting.
- [Medium] tcp: bucket-wide ilb2->bound check defeats O(1) SO_REUSEPORT
  lookup
- [Low] When a bucket has any device-bound listener (ilb2->bound != 0),
  inet_lhash2_lookup()/inet6_lhash2_lookup() still call…
- [Low] The new lockless listener lookup reads sk->sk_bound_dev_if with a
  plain load: `bool bound = sk->sk_bound_dev_if;`…
- [Low] The commit fixes a user-visible listener-selection defect but has
  no Fixes: tag and does not say which tree it targets.

--

tcp: prefer a device-bound listener over an unbound SO_REUSEPORT one

With this commit, inet_lhash2_lookup() and inet6_lhash2_lookup() always
prefer a matching device-bound listener over an unbound one, including
when the unbound one is part of a SO_REUSEPORT group. To keep the fast
reuseport return, each lhash2 bucket counts its device-bound listeners,
and the lookup only keeps scanning past an unbound reuseport pick when
that count is non-zero. Documentation/networking/vrf.rst is updated to
describe the new selection.

> compute_score() scores a listener bound to a device higher than an
> unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() return
> the SO_REUSEPORT pick of the first socket that beats the current best
> score.

[Severity: Low]

This fixes a listener selection problem that users can see, and the
commit message gives a TCP-MD5/VRF example. There is no Fixes: tag, and
the message does not say which tree the patch is for. The plain
SO_BINDTODEVICE + SO_REUSEPORT case never depended on the "unspecified"
wording in vrf.rst.

Could a Fixes: tag be added for the commit that introduced the early
return of the reuseport pick in the lhash2 lookup? Or could the message
say that this is meant as a net-next behaviour change? Either would let
stable maintainers tell which trees need it.

[ ... ]

> diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> index 860145d810ed4..86c58dcc16ead 100644
> --- a/net/ipv4/inet_hashtables.c
> +++ b/net/ipv4/inet_hashtables.c
> @@ -421,18 +421,33 @@ static struct sock *inet_lhash2_lookup(const struct net *net,
>  				const int dif, const int sdif)
>  {
>  	struct sock *sk, *result = NULL;
> +	bool result_bound = false, unbound_reuse = false;
>  	struct hlist_nulls_node *node;
>  	int score, hiscore = 0;
>  
>  	sk_nulls_for_each_rcu(sk, node, &ilb2->nulls_head) {
> +		bool bound = sk->sk_bound_dev_if;

[Severity: Low]

Should this be a READ_ONCE()?

This is a plain load of sk->sk_bound_dev_if, done under rcu_read_lock()
only. The patch expects the field to change on a hashed listener through
sock_bindtoindex_locked(), which writes it like this:

	/* Paired with all READ_ONCE() done locklessly. */
	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);

The local bound drives the skip check, the
"score > 0 && bound && !result_bound" test, the early return and
result_bound. compute_score() also reads the field again with its own
plain loads.

Without READ_ONCE() the compiler may reload the field. A concurrent
SO_BINDTODEVICE could then make one iteration treat the socket as bound
in one check and unbound in another, and KCSAN would report the race.

Would taking one READ_ONCE() snapshot and passing it into
compute_score() keep these decisions consistent? inet6_lhash2_lookup()
has the same read.

> +
> +		/* A matching device-bound socket is always preferred over an
> +		 * unbound one.
> +		 */
> +		if (!bound && (result_bound || unbound_reuse))
> +			continue;
> +
>  		score = compute_score(sk, net, hnum, daddr, dif, sdif);
> -		if (score > hiscore) {
> +		if (score > hiscore || (score > 0 && bound && !result_bound)) {
>  			result = inet_lookup_reuseport(net, sk, skb, doff,
>  						       saddr, sport, daddr, hnum, inet_ehashfn);
> -			if (result)
> +			/* Without device-bound listeners in the bucket, the
> +			 * pick of the first matching reuseport group is final.
> +			 */
> +			if (result && (bound || !READ_ONCE(ilb2->bound)))
>  				return result;

[Severity: Medium]
When ilb2->bound is non-zero and the first match belongs to an unbound
reuseport group, the lookup no longer returns the reuseport pick. It
sets unbound_reuse and walks the rest of ilb2->nulls_head. For every
remaining socket it loads sk_bound_dev_if and the next pointer, and then
skips the socket.

TCP servers often run per-CPU SO_REUSEPORT groups of 64 to 256 sockets.
With such a group, each SYN now walks the whole group instead of
stopping at the first member. On 64-bit with CONFIG_IPV6,
skc_bound_dev_if and skc_nulls_node are in different cachelines of
struct sock_common. That is about two cacheline loads per skipped socket
on the SYN path, which also matters under a SYN flood.
inet6_lhash2_lookup() has the same gate.

The count is kept per lhash2 bucket, not per port or per reuseport
group. tcp_init() sizes lhash2 at one slot per 2 MB of memory, capped at
64K buckets. inet_pernet_hashinfo_alloc() only gives each namespace its
own ehash, so lhash2 is shared by all namespaces.

So a device-bound listener on an unrelated address or port, or in
another namespace, only has to land in the same bucket. That turns off
the fast return for an unbound group that has no device-bound peer at
all. SO_BINDTODEVICE on an unbound socket does not need CAP_NET_RAW, so
an unprivileged process in a container can create such a listener.

The intended case is affected too: a single VRF-bound listener next to a
large unbound group. Bound and unbound listeners share one nulls_head,
so every default VRF SYN now scans all N unbound sockets.

The commit message says the count keeps the fast reuseport return for
everyone else, and compares this to commit acdcecc61285. That commit
keeps has_conns in struct sock_reuseport, so only the affected group
pays for the fallback.

Could the state be scoped more narrowly here, for example to listeners
with the same net, port and address? Alternatively, could device-bound
listeners be placed so the lookup sees them before the unbound group,
and the walk can stop at the first unbound pick? That would have to
keep the AF_INET6 reuseport tail ordering intact. Were any numbers taken
with a large reuseport group sharing a bucket with a device-bound
listener?

[Severity: High]

Here bound describes the scanned socket sk, not the socket that
reuseport_select_sock() returned. Can the two differ?

The commit message says:

  An unbound and a device-bound listener are never in the same
  reuseport group

That is true when a socket is hashed, because inet_reuseport_add_sock()
compares the binding once, at that point:

net/ipv4/inet_hashtables.c:inet_reuseport_add_sock() {
    ...
		    sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
    ...
}

However, this patch supports changing the device of a hashed listener,
and sock_bindtoindex_locked() only adjusts the counter:

	if (IS_ENABLED(CONFIG_INET) && sk_is_tcp(sk) &&
	    !sk->sk_bound_dev_if != !ifindex)
		inet_listen_bound_change(sk, ifindex ? 1 : -1);

TCP has no ->rehash and sk_reuseport_cb is left unchanged, so the socket
stays in its old group.

For example, unbound SO_REUSEPORT listeners A and B share a group. A
then calls SO_BINDTODEVICE(vrf). That needs no CAP_NET_RAW because A was
unbound. With tcp_l3mdev_accept=1, a VRF connection reaches A with
bound == true and score > 0:

inet_lhash2_lookup()
  inet_lookup_reuseport(A)
    reuseport_select_sock()   <- can return the unbound B by hash
  if (result && (bound || ...))
    return result;            <- B is returned as final

If B is scanned first, its pick is kept. A is scanned afterwards, and
the pick from the same group can again be B.

Doesn't this let the unbound listener accept VRF connections when the
VRF has its own listener? That contradicts the new vrf.rst text:

  the unbound socket only accepts connections from VRFs that have
  no listening socket of their own.

The reverse case looks possible too. For default VRF traffic, the pick
from B's group can be the VRF-bound A. A is then returned even though
compute_score(A) would be -1.

The companion selftest ("selftests: net: add tcp_bound_dev_listener
test") seems to avoid this case on purpose. Its listener is "bound
before the unbound listener starts, so that the two are not in the same
reuseport group".

Should a device change move the socket to a new group? Or should the
lookup check the binding of the picked socket, or the limitation be
documented? inet6_lhash2_lookup() has the same check.

>  
> -			result = sk;
> +			unbound_reuse = !!result;

[Severity: Low]

When ilb2->bound is non-zero, inet_lookup_reuseport() has already run
the unbound group's SK_REUSEPORT or classic BPF program through
reuseport_select_sock(). Its result is now only kept for the moment, and
a later matching device-bound listener replaces it.

That includes an SK_DROP verdict, which bpf_run_sk_reuseport() returns
as ERR_PTR(-ECONNREFUSED). Is it intended that a later device-bound
listener silently overrides it?

Whether the program runs at all for a connection it will not get also
depends on bucket order. AF_INET listeners and non-reuseport AF_INET6
listeners are added at the head, and AF_INET6 reuseport listeners at the
tail. Programs with side effects, such as per-selection counters or map
state used for load balancing, would then see selections that never
take effect.

The UDP connected-socket fallback from commit acdcecc61285 also discards
reuseport picks after rescoring, so this has precedent. Could the commit
message mention this behaviour change?

> +			if (!result)
> +				result = sk;
> +			result_bound = bound;
>  			hiscore = score;
>  		}
>  	}

[ ... ]

> @@ -853,6 +870,8 @@ void inet_unhash(struct sock *sk)
>  			reuseport_stop_listen_sock(sk);
>  
>  		__sk_nulls_del_node_init_rcu(sk);
> +		if (sk->sk_bound_dev_if)
> +			WRITE_ONCE(ilb2->bound, ilb2->bound - 1);

[Severity: Medium]

This decrement uses the current sk_bound_dev_if, not whether the socket
was counted in inet_hash(). Can sk_bound_dev_if change without going
through sock_bindtoindex_locked()?

__sock_filter_check_attach_type() gives BPF_CGROUP_INET_SOCK_RELEASE
programs write access to bpf_sock->bound_dev_if:

net/core/filter.c:__sock_filter_check_attach_type() {
    ...
	case offsetof(struct bpf_sock, bound_dev_if):
	case offsetof(struct bpf_sock, mark):
	case offsetof(struct bpf_sock, priority):
		switch (attach_type) {
		case BPF_CGROUP_INET_SOCK_CREATE:
		case BPF_CGROUP_INET_SOCK_RELEASE:
			goto full_access;
    ...
}

sock_filter_convert_ctx_access() turns that write into a direct store to
sk->sk_bound_dev_if.

inet_release() runs the release program while the listener is still
hashed:

inet_release()
  BPF_CGROUP_RUN_PROG_INET_SOCK_RELEASE(sk)   <- may rewrite
                                                 sk_bound_dev_if
  sk->sk_prot->close()
    __tcp_close()
      tcp_set_state(TCP_CLOSE)
        sk_prot->unhash()
          inet_unhash()   <- still TCP_LISTEN, uses the new value

If the program changes the value from 0 to non-zero, ilb2->bound is
decremented with no matching increment. It then either wraps to UINT_MAX
or ends up one below the real number of bound listeners. If the program
changes it from non-zero to 0, the count stays raised for good.

If the count is too low, a bucket that holds a real device-bound
listener can read bound == 0. The lookup then takes the fast path and
returns the unbound reuseport pick again.

All namespaces share lhash2, because inet_pernet_hashinfo_alloc() only
replaces ehash. Other namespaces that hash to the same bucket would be
affected too.

Does this break the "Number of listeners in nulls_head bound to a
device" invariant documented on struct inet_listen_hashbucket?

>  		sock_prot_inuse_add(sock_net(sk), sk->sk_prot, -1);
>  		spin_unlock(&ilb2->lock);
>  	} else {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c%40nexthop.ai
