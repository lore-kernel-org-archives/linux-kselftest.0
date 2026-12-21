Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858440;
	b=jnyhzSw+IhMQcyVQnd5TC1HIfGJzvGWJHs56v0VMCehhgHnIgO5JX59LqiPeJg4iVJh9
	 HaAYpqrhcLaFQ0/h63rUl3lNhhbc9cTOGKVpa/HICblTGQUz1vAtvM4erjfFHfKRAEf6r
	 0SkCbodRP7fO5BP5It3yO42kIT/tfl5PFuOwuxMtZWpWe4PizDruzX+3oHnjvoS0AcBRO
	 DbbyZ4ESf9WhVRafbedp7S+C9hy2OxJhCclioXZIsXr4EecqDI2rOn2kS0oJm36L5i168
	 pPt+9G7w4y67TnzR+nWDBW8tmdl4wAa5MKMeqypmDGFpN5bwsUCWDhM9LCEIQSz7arg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858440;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H7VZuDrdZ8IpDT2/uHAL9T+6TF30G15y1bjf5GrRTWI=;
	b=qATVROQ6BodlJ7tqLQfqKkgBslOqjzpR9HPL/IvOcIt/ZqUYfXJfVz7rCUHc8QaMZpOl
	 A6UIpPQOxgcwrDriPdKMV4SGb1i1nBL54HXJnF0qI+hrNG8hQNp5kvyDewxGeKuLVDQw1
	 oKHOwWZma4AC35VJcqa2HlyNqxYzHIQrW5ZMbAZXpUCA1klQZm3YZX0f5ZPjiLoJV5k1+
	 S92ieZolkvxi331tH99KM2F4E+nG8GI6GGVxcXgHbpuT2R+2rsJQXsE8hQNrHAPtvwM6H
	 4qHbb5+oXbQAwqfQyebN950T78Kp/m0QBFt0MYK80fKcRSoK2s2bPww+ljruwYVXj/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XC0MdXgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F004606A33B;
	Mon, 21 Dec 2026 13:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XC0MdXgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4323F1F000D9;
	Mon, 21 Dec 2026 13:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858439;
	bh=H7VZuDrdZ8IpDT2/uHAL9T+6TF30G15y1bjf5GrRTWI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XC0MdXgrMv2atrFcrzE5YfFic8Jq9//XhuZk0FvBCL//jw2LffAQ2gyVB2yilMrom
	 7VFj0FS1OffIVV3oajSKtuZ/AcHyKHSRpBe0Vma5b9/V15+Z+qWNKxzVFqs60CWwbp
	 vOXvOkFNI8AlFBHlmAzEy278xaD4wAACcpXmN1Y3chJWKcYESkg0JSKjdZk4KR0+K6
	 +btKv0QDS/KXSpOvmfJAkiYwZyiGwwQaLMg7xcMEeEOsDW0XjUyuDHqV9MbWVDUvcs
	 aLAkdLN7aQZNtzR+mo6485JFviBM5jU2ERa6coegTJgtbnG4Ot60ItEOkyJM4b1THv
	 KmEzvbOQAcREA==
Subject:
 Re: [PATCH net v2 2/2] selftests: net: cover learned VXLAN FDB migration
From: netdev-bot+sashiko@kernel.org
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 13:07:18 +0000
Message-ID: <179785843883.3147.2192112879064118638@kernel.org>
In-Reply-To: <20261217122929.38361-3-wangliang.w@bytedance.com>
References: <20261217122929.38361-3-wangliang.w@bytedance.com>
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

- [Medium] `select_cpus()`
  (tools/testing/selftests/net/test_vxlan_fdb_migration.sh) takes the…
- [Low] The new test reports FAIL in environments that should produce
  SKIP.
- [Low] selftests: net: setup() omits net.ipv6.conf.all.accept_dad=0

--

selftests: net: cover learned VXLAN FDB migration

This adds a selftest in which a learned VXLAN MAC moves between two VTEPs.
The VTEPs are reached through different underlay gateways and interfaces.
The test warms the destination cache on up to two allowed CPUs and
triggers migration with a frame from the new VTEP. It then checks the FDB
destination and unicast delivery separately, for both IPv4 and IPv6 outer
tunnels.

> diff --git a/tools/testing/selftests/net/test_vxlan_fdb_migration.sh b/tools/testing/selftests/net/test_vxlan_fdb_migration.sh
> new file mode 100755
> index 0000000000000..cd8d75a942c17
> --- /dev/null
> +++ b/tools/testing/selftests/net/test_vxlan_fdb_migration.sh
> @@ -0,0 +1,283 @@

[ ... ]

> +select_cpus()
> +{
> +	local mask range first last cpu
> +
> +	mask=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
> +	for range in ${mask//,/ }; do
> +		first=${range%-*}
> +		last=${range#*-}
> +		for ((cpu = first; cpu <= last; cpu++)); do
> +			CPUS+=("$cpu")
> +			((${#CPUS[@]} == 2)) && return
> +		done
> +	done
> +}

[Severity: Medium]
Can select_cpus() pick a CPU that is offline?

Cpus_allowed_list comes from the task's cpus_mask, and that mask can still
contain offline CPUs. sched_init_smp() sets init's mask to the
housekeeping mask, which is the possible mask when no isolation is
configured. The cpuset hotplug code also leaves tasks in the top cpuset
alone:

kernel/cgroup/cpuset.c:cpuset_handle_hotplug() {
    ...
		/* we don't mess with cpumasks of tasks in top_cpuset */
    ...
}

CPU0 or CPU1 can be offline in real setups, for example:

  - a CPU offlined by hand
  - POWER with ppc64_cpu --smt=off
  - nosmt with adjacent sibling numbering

In that case, taskset -c "$cpu" in send_and_check() would fail.
sched_setaffinity()->__set_cpus_allowed_ptr_locked() returns -EINVAL when
the new mask has no active CPU:

kernel/sched/core.c:__set_cpus_allowed_ptr_locked() {
    ...
	dest_cpu = cpumask_any_and_distribute(cpu_valid_mask, ctx->new_mask);
	if (dest_cpu >= nr_cpu_ids) {
		ret = -EINVAL;
    ...
}

send_and_check() then returns 1, and migration_test() reports "Failed to
warm the caches with traffic to VTEP A" as a FAIL.

Would it be better to pick only online CPUs here, or to skip when none are
usable?

> +
> +setup()
> +{
> +	local family=$1
> +	local ns addr
> +
> +	setup_ns local_ns a_ns b_ns || return $?
> +
> +	# Avoid waiting for DAD of automatically generated link-local addresses.
> +	if [[ $family == 6 ]]; then
> +		for ns in "$local_ns" "$a_ns" "$b_ns"; do
> +			ip netns exec "$ns" sysctl -qw \
> +				net.ipv6.conf.default.accept_dad=0 || return 1
> +		done
> +	fi

[Severity: Low]
Does setting only the default knob fully disable DAD for the
automatically generated link-local addresses?

addrconf_dad_begin() skips DAD only when both the all value and the
per-interface value are below 1:

net/ipv6/addrconf.c:addrconf_dad_begin() {
    ...
	    (READ_ONCE(net->ipv6.devconf_all->accept_dad) < 1 &&
	     READ_ONCE(idev->cnf.accept_dad) < 1) ||
    ...
}

In a fresh namespace all.accept_dad starts at 0, so default=0 is
enough there. When net.core.devconf_inherit_init_net is 1 or 3,
though, addrconf_init_net() copies devconf_all from init_net or from
the current netns. If net.ipv6.conf.all.accept_dad is 1 or higher in
that namespace, the temporary namespaces inherit it. DAD then still
runs on the link-local addresses of veth-a, veth-b and eth0.

That matters for the underlay ping at the end of setup(). The ping is
sourced from 2001:db8:3::1 on lo. ndisc_solicit() does not find that
address on veth-a under strict checking, so it passes a NULL saddr.
ndisc_send_ns() then falls back to ipv6_get_lladdr(), which ignores
tentative addresses. While the link-local is still in DAD, it returns
without sending a Neighbor Solicitation. With -c 1 -W 2 the ping can
time out, and "IPv6 topology setup" is reported as FAIL.

Would it make sense to also write net.ipv6.conf.all.accept_dad=0 in
this loop? That would match what the commit message describes for
the temporary IPv6 namespaces.

[Severity: Low]
Will environments that should report SKIP end up reporting FAIL here?

When namespace creation fails, setup_ns() in lib.sh deliberately returns
$ksft_skip:

tools/testing/selftests/net/lib.sh:setup_ns() {
    ...
		if ! ip netns add "${!ns_name}"; then
			echo "Failed to create namespace $ns_name"
			cleanup_ns "${ns_list[@]}"
			return $ksft_skip
		fi
    ...
}

setup() passes that status up unchanged. migration_test() then hands it
to check_err(), which records any non-zero value as $ksft_fail:

tools/testing/selftests/net/test_vxlan_fdb_migration.sh:migration_test() {
    ...
	setup "$family"
	check_err $? "Topology setup failed"
    ...
}

As a result, "IPv$family topology setup" is logged as FAIL and
EXIT_STATUS is set to fail.

The IPv6 sub-test looks similar. On a kernel without usable IPv6 (for
example one booted with ipv6.disable=1), the accept_dad sysctl write
above fails and setup() returns 1. "IPv6 topology setup" is then reported
as FAIL.

Could these cases go through log_test_skip() instead?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217122929.38361-1-wangliang.w%40bytedance.com
