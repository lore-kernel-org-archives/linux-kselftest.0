Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053800;
	b=kBq1vu14WxczBmyaCTBQPv965WeEA7Cpexdzw7OgyAhJqPu7pCSMghDd1VufY5aL6ewG
	 WCai9RSHT1shIrCsdS1X3mbn2hoiQbuvsUBje1cI3Ksy53UGzRCCyp6KasvW4OYw3dbal
	 XXba3SEhcY+JDUH5JY15BtmFiDNulNqwKhhsGmj/m3F4dVhdwjwBqayXBAdo0uwE4m9QC
	 X7Vmj2AqsRUnXh1cMo25lPAGGoSV9BxT0VAjs8xDPzohbWaCBj95V4pnho/Q+NlhZAWTy
	 Wna7MLKfCRs0iS53/+lyzv70MJHuTyKWApx1+9Q/QJAbzpObBvsx2sctFDxYTrPm5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053800;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CruNGMp6C8fApPTXZD6G3J1LCVolMZ/dSujDI7aQwrw=;
	b=bymLnmx9RJ6XXhmWs9BqRSApyTEUy4+rYWcKbNXwceaVWvtPdNhv/TKiiUrgQcTYokh1
	 r5n1PbQK6BNiz0de5CqUaTIkv1PSTuD/U4vjwU0xnQIyOOBq+z68N61HfC3qpapaGoWe5
	 zli6SO5Ya8+JlPj2x5SnE+BniaBAvGk6PjKqkj2vT81CNU2lfGQZqsx0KgBLuOqg9xCgy
	 XNRT9PAnjZCScVEkEvq0E6ANwHLO0o3Zey6r+JJ/+JhOOFGfCY5a6XAAybgMrCvtfSl5D
	 AmjYkmacNNK4WFG/rESPEsJb8BbSHyptbbsQi2CxDX/hhli5KmkEihSnT2yrM02Rj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3OEDJXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E175606A329;
	Sat, 12 Dec 2026 05:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3OEDJXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46EAE1F00936;
	Sat, 12 Dec 2026 05:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053799;
	bh=CruNGMp6C8fApPTXZD6G3J1LCVolMZ/dSujDI7aQwrw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F3OEDJXryn2A6DLFDWNztOsMyBud2mrf5LtIfxZLSP6cv3UJA5+2NgcUKBgWbkVPl
	 XW3HenN/yhwuly27cSfWcsHZCBlgGBAqGEApMI7X768EXl8opYXRC+LzrnVRM115sA
	 a13N3stbbarPjjJf30N4CFnDD8OvdW8KLP3iNegGhYaoGcZdxYvXOCmmvDwywTJN11
	 cX5aWlxpcoswLV2UUUqCzeuZMRDZhoVtP+doybiWEppOENlL2VWOZym8kL1uyF4iFQ
	 uf4DIhIy+CAd6oH1uBwKpRfZj1X9nSjBtdiEd5jynS2ufqVqoazO73KC7pJ4ewtZ/V
	 ZWpMYLaRmMRjA==
Subject: Re: [PATCH net 2/2] selftests: net: cover learned VXLAN FDB migration
From: netdev-bot+sashiko@kernel.org
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Sat, 12 Dec 2026 05:36:38 +0000
Message-ID: <179705379880.3148.14986418133076628669@kernel.org>
In-Reply-To: <20261208051402.62287-6-wangliang.w@bytedance.com>
References: <20261208051402.62287-6-wangliang.w@bytedance.com>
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

- [Medium] In test_vxlan_fdb_migration.sh, a namespace-creation failure
  is reported as FAIL when it should be SKIP.
- [Medium] select_cpus() takes the first two entries of /proc/self/status
  Cpus_allowed_list without checking that those CPUs are online.
- [Low] selftests: net: setup() misses net.ipv6.conf.all.accept_dad=0

--

selftests: net: cover learned VXLAN FDB migration

This adds a selftest where a learned VXLAN MAC moves between two VTEPs
that are reached through different underlay gateways and interfaces. Before
each move it warms the per-CPU destination caches on up to two allowed
CPUs. It then checks the FDB destination and unicast delivery separately,
for both IPv4 and IPv6 outer tunnels.

> diff --git a/tools/testing/selftests/net/test_vxlan_fdb_migration.sh b/tools/testing/selftests/net/test_vxlan_fdb_migration.sh
> new file mode 100755
> index 0000000000000..52dfa81db26a0
> --- /dev/null
> +++ b/tools/testing/selftests/net/test_vxlan_fdb_migration.sh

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

[Severity: Low]
Does this fully disable DAD in the new namespaces?

addrconf_dad_begin() only skips DAD when both the global and the
per-device values are below 1:

net/ipv6/addrconf.c:addrconf_dad_begin() {
    ...
	    (READ_ONCE(net->ipv6.devconf_all->accept_dad) < 1 &&
	     READ_ONCE(idev->cnf.accept_dad) < 1) ||
    ...
}

A fresh namespace normally starts with all.accept_dad=0, so the
default-only setting is enough in that case. That changes when
net.core.devconf_inherit_init_net is 1 or 3. addrconf_init_net() then
copies devconf_all from init_net or from the creating namespace. If
that namespace has net.ipv6.conf.all.accept_dad >= 1, DAD still runs
on the automatically generated link-local addresses of veth-a, veth-b
and eth0, even though default.accept_dad is 0 in local_ns, a_ns and
b_ns.

This affects the underlay ping at the end of setup(). The source
address 2001:db8:3::1 lives on lo, so ndisc_solicit() does not use it
as the NS source on veth-a or veth-b. ndisc_send_ns() then falls back
to ipv6_get_lladdr() and excludes IFA_F_TENTATIVE | IFA_F_OPTIMISTIC.
While the link-local address is still tentative, it returns without
sending a Neighbor Solicitation. The single ping with -c 1 -W 2 then
races DAD and can report "IPv6 topology setup [FAIL]" on a correct
kernel.

Could this also set net.ipv6.conf.all.accept_dad=0 in each namespace?
test_vxlan_mdb.sh already sets both knobs, for example.

[Severity: Medium]
Can select_cpus() pick a CPU that is offline?

Cpus_allowed_list shows task->cpus_mask. With no isolation configured,
sched_init_smp() sets init's affinity to housekeeping_cpumask(HK_TYPE_DOMAIN).
That falls back to cpu_possible_mask:

kernel/sched/isolation.c:housekeeping_cpumask() {
    ...
	if (!mask)
		mask = cpu_possible_mask;
	return mask;
}

Child tasks inherit this mask, and CPU hot-unplug does not shrink it for
tasks in the top cpuset. Take a 1-vCPU guest with hotplug slots, or a system
after "echo 0 > /sys/devices/system/cpu/cpu1/online". On either one,
CPUS=(0 1).

In send_and_check(), "taskset -c 1" would then fail with -EINVAL from
__set_cpus_allowed_ptr_locked():

	dest_cpu = cpumask_any_and_distribute(cpu_valid_mask, ctx->new_mask);
	if (dest_cpu >= nr_cpu_ids) {
		ret = -EINVAL;
		goto out;
	}

When that happens, mausezahn never runs and "|| return 1" fires. The test
then logs "IPv4 warm VTEP A caches on CPUs 0 1 [FAIL]" on a correct kernel,
and the same happens for IPv6.

Would it be better to intersect the list with
/sys/devices/system/cpu/online? Another option is to skip a CPU when taskset
cannot bind to it.

[ ... ]

> +setup()
> +{
> +	local family=$1
> +	local ns addr
> +
> +	setup_ns local_ns a_ns b_ns || return $?

[Severity: Medium]
Is a namespace creation failure meant to be reported as FAIL here?

When "ip netns add" fails, setup_ns() in lib.sh returns $ksft_skip.
setup() passes that status through unchanged, and migration_test() hands
it straight to check_err():

> +	RET=0
> +	setup "$family"
> +	check_err $? "Topology setup failed"
> +	if ((RET)); then
> +		log_test "IPv$family topology setup"

check_err() only tests whether err is non-zero:

tools/testing/selftests/net/lib.sh:check_err() {
    ...
	if ((err)); then
		if [[ $FAIL_TO_XFAIL = yes ]]; then
			ret_set_ksft_status $ksft_xfail "$msg"
		else
			ret_set_ksft_status $ksft_fail "$msg"
    ...
}

As a result, log_test prints "IPv4 topology setup [FAIL]" (and the same for
IPv6), and EXIT_STATUS gets a failure instead of a skip. This can happen in
a container that cannot mount /run/netns.

Other tests in this directory handle this case as a skip. fou_gre_gro.sh
uses "setup_ns NSEND NRECV || return $ksft_skip" followed by
log_test_skip, and nsh_gso.sh uses "|| exit $ksft_skip". Could this test do
the same?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208051402.62287-4-wangliang.w%40bytedance.com
