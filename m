Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345345;
	b=m2MId4c+bTfqUr2aD7he+WhATxIE7gNuZ+NNoj+DPU1iJH5PHsej/jzcID4tcPLJ+c5m
	 1V0jIPL8bm3oBfR0FSPobY4OSJmf0fAogsjtL2Qrf/1w7voUT1YxdzPa+zSGFRbLsenGF
	 eU2LKoz7o8YoqA1JnS5fKAWkBivhZqxVUIDWwCcV+B2tGJz2sPw+oIs/vn1VjSE1kEoua
	 yDJSHCgHh3ToTrmlZhsz2apI5k72TA7yC9q+JtfZjQh73fueQlYrAj+VuLF/8mu0z9bgc
	 HtC/ID6CpWVcNpNStlWpFOeeqCGr11INVIwvqv3rz64fLiaH3sZWNXlkpsMhwoY9B0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345345;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Yg9ODAUILMf1fALjzm1r8m0geZD/Sd4WvirnalrTVs8=;
	b=iG2K6VzUq3zhAe+mzQhOqnydVUklaEfJP2j0je5r2dR98Pnl/0qDCrOH8jS02tDnlpNG
	 TVEvItmvsJBWEv/zAmgkotTHYiMPeeNyWlrMAWaoMsI9bvXAbRuzervS08tPR2MYAV6sh
	 QNq54Cc9j9eYO9QAX79OkGv4D/DiWFxeeb1JF2nuil/uGfN0rvxa2TSdq8Ooqva73RjY1
	 n9do55epmlHl6g7LC05BPS4F9j7KawJ+FCNL0tJPWhsOOI+L/T/ZqKCrz7LR/15/fCIhv
	 CpxFsDogeveyxCSuM+AbxXpgE10GRkfolVpAF9JWmfMWhAuswXNnQPezJGTaK7PHLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMVTlfML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A31606A32D;
	Sun, 27 Dec 2026 04:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMVTlfML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED231F000DD;
	Sun, 27 Dec 2026 04:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345345;
	bh=Yg9ODAUILMf1fALjzm1r8m0geZD/Sd4WvirnalrTVs8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QMVTlfMLlfLgtiYVzAyQa8T3BwiH3KyKsfb/PkKFNv1Qui74DY1HpzuRYKNlm2WAy
	 NR6Qj6G8cNp0f2cAqsOepqaQFJFhvphdJVWJrz0U0+fTmEldzFwANGQSpSyHodhduW
	 aGqB1F/9xos6Y7uBLpCMiynTeapwUMntvwcZ6amB/JtHQNXgk6ZfzQ/6WQR29CnkI/
	 jvqLhdOZ3qBc5oZbi7PvdzYCGZ8gv9nCTaFWUEhqYNh0sMnp6MALTrT7lXEbfPFeoY
	 Z4VprBCiMFoYbgvssUtQM3tWQBDDkDWwJE60zTVx+51uNLwBew6BjJmQKa/Y6nLqO9
	 dHbCVPLTGdk9A==
Subject: Re: [PATCH net v9 2/2] selftests: net: add a test for vxlan snooping
 moving a MAC
From: netdev-bot+sashiko@kernel.org
To: ilskdw@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuniyu@google.com, mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 wangliang.w@bytedance.com
Date: Sun, 27 Dec 2026 04:22:23 +0000
Message-ID: <179834534396.179043.3040583475946831706@kernel.org>
In-Reply-To: <20261223040634.68930-3-ilskdw@gmail.com>
References: <20261223040634.68930-3-ilskdw@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The kernel fix covered by this selftest, commit "vxlan: reset
  the remote's dst cache when snooping moves a MAC" in the same series,…
- [Low] tools/testing/selftests/net/test_vxlan_snoop_move.sh pins its
  pings to the first CPU in Cpus_allowed_list without checking that the…
- [Low] tools/testing/selftests/net/test_vxlan_snoop_move.sh does not
  check that ping and bridge are installed before calling tests_run.
- [Low] selftests: net: silent log_test_skip() calls and hand-rolled
  taskset check

--

selftests: net: add a test for vxlan snooping moving a MAC

This commit adds a selftest for a learning VXLAN device that snoops a known
MAC from a different remote. It covers a move to an IPv4 remote behind a
router, a move from a global to a link-local IPv6 remote, and traffic from the
remote of dynamic and static entries that have a "via" device.

> diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
> new file mode 100755
> index 0000000000000..c424e6788cf4a
> --- /dev/null
> +++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
> @@ -0,0 +1,244 @@

[ ... ]

> +ping_ns()
> +{
> +	local ns=$1; shift
> +
> +	ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" &> /dev/null
> +}
> +
> +ping_pinned()
> +{
> +	local ns=$1; shift
> +
> +	taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
> +		&> /dev/null
> +}

[ ... ]

> +test_move_behind_router()
> +{

[ ... ]

> +	if [[ ! $CPU =~ ^[0-9]+$ || ! -x $(command -v taskset) ]]; then
> +		log_test_skip "$name"
> +		return
> +	fi

[Severity: Low]
Could these skips say why the test was skipped?

log_test_skip() in lib.sh clears retmsg and passes its arguments on to
log_test(), which only adds a reason in parentheses when it is given a
second argument. Here only $name is passed, so the result is a bare SKIP
line. Someone reading the log can't tell whether taskset is missing or
no usable CPU could be parsed from Cpus_allowed_list.

The taskset half of this condition also open-codes check_command() from
lib.sh, which does the same command -v test and logs "taskset not
installed" when it fails. Could the guard be split, with something like
this for taskset:

	check_command taskset || return

and a separate check for CPU that passes its own reason to
log_test_skip()?

The setup_ns failure branches in test_move_behind_router(),
test_move_to_link_local() and same_remote_via() have the same problem.
Would it make sense to pass a reason there too, for example:

	log_test_skip "$name" "setup_ns failed"

[ ... ]

> +	ping_pinned "$ex" 192.168.0.10
> +	check_err $? "ping before the move failed"
> +
> +	ip -n "$a" link set vx0 down
> +	ip -n "$b" link set vx0 up
> +	ip netns exec "$b" ping -c 1 -W 1 192.168.0.1 &> /dev/null

[Severity: High]
This question is about the fix that this test covers, "vxlan: reset the
remote's dst cache when snooping moves a MAC", from earlier in the series.

Can the old remote's route still end up cached for the new remote if a
transmit runs concurrently with the move?

vxlan_snoop_move() in drivers/net/vxlan/vxlan_core.c resets the cache and then
stores the new remote under vxlan->hash_lock:

	dst_cache_reset(&rdst->dst_cache);
	rdst->remote_ip = *src_ip;
	rdst->remote_ifindex = ifindex;

vxlan_xmit_one() doesn't take that lock. It copies the address first and only
uses the cache later, in udp_tunnel_dst_lookup():

	key.u.ipv4.dst = rdst->remote_ip.sin.sin_addr.s_addr;
	...
	rt = udp_tunnel_dst_lookup(skb, dev, vxlan->net, ifindex,
				   &saddr, pkey, src_port, dst_port,
				   tos, use_cache ? dst_cache : NULL);

Would this sequence be possible?

CPU0 vxlan_xmit_one()
  copies the old remote_ip into key.u.ipv4.dst

CPU1 vxlan_snoop_move()
  dst_cache_reset() sets reset_ts = J
  stores the new remote_ip and remote_ifindex

jiffies advances to J+1

CPU0 udp_tunnel_dst_lookup()
  dst_cache_get_ip4() rejects the previous entry and sets refresh_ts = J+1
  looks up the old address
  dst_cache_set_ip4() stores that route

After that, dst_cache_per_cpu_get() on CPU0 sees refresh_ts later than
reset_ts and returns the old route for packets to the new remote. With the old
remote on-link and the new one behind a router, wouldn't traffic from that CPU
be blackholed again until the cached route is invalidated or the cache is
reset?

A transmit that starts after the reset but before the stores can also read the
old address. The rollback path in vxlan_snoop_move(), used when
vxlan_fdb_notify() fails, has the same reset-before-store order, so could a
route for the rejected remote stay cached there?

Moving the reset after the stores would narrow the window, but a transmit may
already hold the old address by then. Could the address, interface and cache
be changed as one unit for lockless readers, for example by publishing a new
vxlan_rdst through RCU?

The test doesn't exercise this case. The only traffic around the move in
test_move_behind_router() is the single ping from b, so nothing is
deliberately transmitting from ex in parallel with the snoop update.

> +
> +	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 10.0.2.2 "
> +	check_err $? "fdb entry did not move to the new remote"

[ ... ]

> +CPU=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
> +CPU=${CPU%%[-,]*}

[Severity: Low]
What happens here if the lowest allowed CPU is offline?

task_cpus_allowed() in fs/proc/array.c prints task->cpus_mask as is, without
intersecting it with the online mask, so CPU can be set to an offline CPU.

The guard in test_move_behind_router() only checks that CPU is numeric and
that taskset is executable. In that case taskset in ping_pinned() would fail
with -EINVAL before ping runs, and its error goes to /dev/null.

Would the test then report "ping before the move failed" on a correct kernel?
Adding a check such as taskset -c "$CPU" true to the existing guard would turn
this into a skip.

> +
> +trap cleanup EXIT
> +tests_run

[Severity: Low]
Should the script check that ping and bridge are installed before calling
tests_run?

If ping is missing, ping_ns() and ping_pinned() return non-zero and send the
"command not found" message to /dev/null, so check_err records a connectivity
failure.

If bridge is missing, the fdb setup commands fail, and checks like this one in
test_move_behind_router() report a VXLAN problem instead of a skip:

	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 10.0.2.2 "
	check_err $? "fdb entry did not move to the new remote"

lib.sh already provides require_command() for this, and
test_vxlan_vnifilter_notify.sh uses it for bridge. Could the same be done here
for both tools?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223040634.68930-1-ilskdw%40gmail.com
