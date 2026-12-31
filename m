Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705613;
	b=p1uKzkZhGllwBf4gC0SQvJFENE4pD9m20ueFr3A0YgbvGoRqD1MOg9N4snHGa0sbeHA0
	 /mocXm4EgscVKeBts+AbDj+J2aXCoIxHAmlX1rZbJwIEGa/galzmyWSZug7uorFujRDEq
	 +sgRB1vLbWx02NZFuKgHP7LgjiEdnKudOzj7uiGCl1nyPZMbQmEAhZxUOTmKtlKvE7IP6
	 9+B8IoJtHEgjVD4BEZjxmw30Mz8fDyn42HvXion6Z3N5qNuuBrJl6vhIgYzetibOYH3cZ
	 dxisInRpnx+j/9c8lKYoHq1C20iKqQmd+sVPj/u4D17qd3Yo0S7vxN+izx1ZMWIoItw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705613;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K4EqWXPikk3Fx7Fp55CxxRVDYW13hnT0Jj1OAzjDzgI=;
	b=u0Ce2TMPQxBdaKS1Y91i7zYo07dvj4T12YghXD5hWcT5i8Xif1bbujKlRXU2Rm7K0dDT
	 pSlaOuWleLlZ2M5CCTKuBB5fad5+oRalkXwhqyIHBTvT8nleZzmXYGdW3OQl3wFrZFk8Q
	 UcAeDbqGS8srfqS5NMAt5NF3Cp94wJMneM/3avOHb2AjoclYLz46tGOMZmx1hDMlgcAp9
	 3jn3ebLwVfMNYah596RTsY/XRYh3SYRiUFznAhemRdyYXk+Ph/yPCF7FkKMkNOmn6YQge
	 /JE8mxwCm1GfJuDbtQ1vttf2k6JbJ1tlYYCORgRTVlL45oVZkCwVI+lIBfR3dlNFGng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atL0bYjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CEC606A683;
	Thu, 31 Dec 2026 08:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atL0bYjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229811F000E7;
	Thu, 31 Dec 2026 08:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705613;
	bh=K4EqWXPikk3Fx7Fp55CxxRVDYW13hnT0Jj1OAzjDzgI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=atL0bYjf7eaZhwZaQWMpf853vYmBw1lkUw362XMZwDOfYUhta1lSEpAHi0+Nh2YWk
	 Y8V6Yqob4sb+VlgCn5sNDuT+yReAz6zw+iCn4Xf74zTYouGFyQ5DSVIoPjbFoAYwQ9
	 GOXcP/8vhOO4p+qB5iLVtH3rCloP4y1FDkZVEXu1htgIkAcTGzGBWqxT1DcDNpO+fe
	 1ok5p72Bzvie+NiNgvB/6+WVF1AjbaSc8EXLRQXimqZC5vhE5e+F8/WTpziqcbWRgd
	 sbkhFo1wjEvvsyjn1BBmC5a+1T482zeOqm4mmEjy/0lgbZXvUUXPHajnD3aXhKnVn5
	 BLyCbAgcM5O/A==
Subject: Re: [PATCH ipsec-next v4 3/3] selftests: net: xfrm_state: test TCP
 GSO forwarded into an SA
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, shuah@kernel.org, cratiu@nvidia.com,
 z2ad0nam@gmail.com, antony@phenome.org, lucien.xin@gmail.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 08:26:51 +0000
Message-ID: <179870561167.2435140.11844356761581139984@kernel.org>
In-Reply-To: <348d1a6354f018c95a31aacdacc6fdf89dcc3e6f.1798466595.git.julius@bairaktaris.de>
References: <348d1a6354f018c95a31aacdacc6fdf89dcc3e6f.1798466595.git.julius@bairaktaris.de>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] In tools/testing/selftests/net/xfrm_state.sh, vxlan_gso_ipv4
  and vxlan_gso_ipv6 can report PASS when no VXLAN tunnel exists.
- [Medium] esp_gso() in tools/testing/selftests/net/xfrm_state.sh
  requires tx_dropped on s1's eth0 to be exactly 0.
- [Low] selftests: net: esp_gso_check() skips built-in ESP offload
  without modprobe

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but it affects the
  new cases.

--

selftests: net: xfrm_state: test TCP GSO forwarded into an SA

This commit adds four cases to xfrm_state.sh in which gateway s1 forwards a
TCP GSO stream into a BEET SA or, after VXLAN decapsulation, into a tunnel
mode SA. A case passes when b receives all data, s1 eth0 reports no tx drops
and the average packet counted by the SA is larger than the MTU. It also
enables CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD for the IPv6 cases.

> diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
> index f6c54a6496d71..3b1b51669ec6d 100755
> --- a/tools/testing/selftests/net/xfrm_state.sh
> +++ b/tools/testing/selftests/net/xfrm_state.sh

[ ... ]

> @@ -390,6 +399,40 @@ setup_xfrm_mode() {
>  		sel src "${s1_src_net}" dst "${s1_dst_net}" dir in
>  }
>  

[ ... ]

> +vxlan_add() {
> +	local ns=$1
> +	local laddr=$2
> +	local raddr=$3
> +	local addr=$4
> +
> +	run_cmd ip -n "${ns}" link add vxlan0 type vxlan id 1 dstport 4789 \
> +		local "${laddr}" remote "${raddr}"
> +	addr_add "${ns}" "${addr}/${prefix_len}" vxlan0
> +}
> +
> +# a reaches b through a VXLAN tunnel to s1, b answers past it.
> +setup_vxlan() {
> +	local a="${prefix}${s}1${S}1"
> +	local s1="${prefix}${s}2${S}2"
> +	local net="${prefix}${s}10${S}"
> +
> +	vxlan_add "${NS_A}" "${a}" "${s1}" "${net}1"
> +	vxlan_add "${NS_S1}" "${s1}" "${a}" "${net}2"
> +	run_cmd "${ns_a[@]}" ip route replace "${dst_net}" via "${net}2" src "${a}"
> +}

[Severity: Medium]
Can vxlan_gso_ipv4 and vxlan_gso_ipv6 pass when no VXLAN tunnel exists?

The device, its addresses and the replacement route are all set up without a
check that they succeeded. The two run_cmd() calls here cannot report a
failure, because run_cmd_err() always returns success:

tools/testing/selftests/net/xfrm_state.sh:run_cmd_err() {
	...
	out="$($cmd 2>&1)" && rc=0 || rc=$?
	...
	return 0
}

run_cmd() {
	run_cmd_err "$@" || exit 1
}

If the ip link add for vxlan0 fails, for example because the CONFIG_VXLAN=m
module is not installed, the route replace via ${net}2 should fail as well.
setup() still returns 0, so the skip in test_vxlan_gso_ipv4() and
test_vxlan_gso_ipv6() is not taken.

The route to b that setup_network() installed then stays in place, and the
stream is forwarded natively into the tunnel mode SA. Plain forwarded GSO
traffic can meet all the conditions checked at the end of esp_gso():

	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
		[ "${dropped}" -eq 0 ] && \
		[ "${sa:-0}" -gt $((${pkts:-0} * 1500)) ]

Such packets were never encapsulated, so they would not exercise the stale
inner_protocol handling in xfrm_output():

	/* A removed tunnel leaves inner_protocol set. */
	if (!skb->encapsulation)
		skb->inner_protocol = 0;

Could setup_vxlan() return an error when vxlan0 or the route cannot be
created, or could the case check the vxlan0 rx counters on s1?

[ ... ]

> @@ -478,6 +524,86 @@ test_unreachable_gw_ipv4() {
>  	return "${rc}"
>  }
>  

[ ... ]

> +esp_gso() {

[ ... ]

> +	dropped=$(ip netns exec "${NS_S1}" \
> +		cat /sys/class/net/eth0/statistics/tx_dropped)
> +
> +	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
> +	out="${out} SA on s1 ${sa:-0} bytes in ${pkts:-0} packets,"
> +	out="${out} s1 eth0 tx_dropped ${dropped}"

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but is
this summary lost when a GSO case fails with -v or -vv?

log_test_error() calls show_icmp_filter() before it prints cmd and out:

	if [ "$VERBOSE" -gt 0 ]; then
		show_icmp_filter
	fi
	printf "TEST: %-60s [ FAIL ]  %s\n" "${desc}" "${name}"
	[ -n "${cmd}" ] && printf '%s\n\n' "${cmd}"
	[ -n "${out}" ] && printf '%s\n\n' "${out}"

show_icmp_filter() runs nft list ruleset through run_cmd(), which overwrites
both globals. The socat exit code, received size, SA counters and tx_dropped
value collected here would then only be shown when the test runs without -v.

Would it make sense for log_test_error() to save or print cmd and out before
it calls show_icmp_filter()?

> +	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
> +		[ "${dropped}" -eq 0 ] && \
> +		[ "${sa:-0}" -gt $((${pkts:-0} * 1500)) ]
> +}

[Severity: Medium]
Could requiring tx_dropped to be exactly 0 in esp_gso() make these cases fail
intermittently, even when the ESP GSO code is correct?

eth0 on s1 is a veth device, and veth_xmit() also counts a drop when the
receive path of the peer returns NET_RX_DROP:

drivers/net/veth.c:veth_xmit() {
	...
	case NET_RX_DROP: /* same as NET_XMIT_DROP */
drop:
		atomic64_inc(&priv->dropped);
	...
}

enqueue_to_backlog() returns NET_RX_DROP when the per-CPU backlog is full:

net/core/dev.c:enqueue_to_backlog() {
	...
	if (unlikely(qlen > max_backlog) ||
	    skb_flow_limit(skb, qlen, max_backlog))
		goto cpu_backlog_drop;
	...
}

Each forwarded GSO packet becomes up to about 45 ESP packets on s1 egress,
and each of those is queued separately. With the default max_backlog of 1000,
about 23 full-size GSO packets segmented before the backlog drains would be
enough to exceed the limit.

TCP would recover and b would receive all 4000000 bytes, but the case would
still fail on the tx_dropped check.

This comes from reading the code and was not reproduced. Congestion control
may keep the number of segments in flight well below that limit.

Would a small tolerance, or a comparison with the number of GSO packets the
SA counted, still catch the BEET bug without depending on queue drops?

[ ... ]

> @@ -478,6 +524,86 @@ test_unreachable_gw_ipv4() {
>  	return "${rc}"
>  }
>  
> +# An SA takes the ESP offload type of its family when it is added, without
> +# loading the module, so the type must be registered before the SAs are.
> +esp_gso_check() {
> +	local mod=$1
> +
> +	if ! command -v socat > /dev/null; then
> +		echo "  socat not found"
> +		return "$ksft_skip"
> +	fi
> +	if ! modprobe -q "${mod}"; then
> +		echo "  ${mod} not available"
> +		return "$ksft_skip"
> +	fi
> +}
> +
> +# a sends TCP as GSO packets and veth passes them on whole, so s1 forwards
> +# GSO packets into the SA. With the ESP offload type registered, they take
> +# the ESP GSO path in software, without an offload device. All data must
> +# reach b through the SA, s1 must not drop packets on its egress, and the SA
> +# must count GSO packets, which are larger than the MTU of 1500 on average.
> +esp_gso() {
> +	local listen=$1
> +	local connect=$2
> +	local len=4000000
> +	local dropped
> +	local pkts
> +	local recv
> +	local pid
> +	local sa
> +
> +	gso_tmp=$(mktemp)
> +	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
> +		"OPEN:${gso_tmp},creat,trunc" &
> +	pid=$!
> +	wait_local_port_listen "${NS_B}" 8000 tcp
> +
> +	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
> +		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
> +	[ "${rc}" -ne 0 ] && kill "${pid}" 2> /dev/null
> +	wait "${pid}"
> +	recv=$(stat -c %s "${gso_tmp}")
> +	rm -f "${gso_tmp}"
> +	read -r sa pkts <<< "$(ip netns exec "${NS_S1}" \
> +		ip -s xfrm state list spi 1 | \
> +		sed -n 's/^[[:space:]]*\([0-9]*\)(bytes), \([0-9]*\)(packets).*/\1 \2/p')"
> +	dropped=$(ip netns exec "${NS_S1}" \
> +		cat /sys/class/net/eth0/statistics/tx_dropped)
> +
> +	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
> +	out="${out} SA on s1 ${sa:-0} bytes in ${pkts:-0} packets,"
> +	out="${out} s1 eth0 tx_dropped ${dropped}"
> +	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
> +		[ "${dropped}" -eq 0 ] && \
> +		[ "${sa:-0}" -gt $((${pkts:-0} * 1500)) ]
> +}
> +
> +test_beet_gso_ipv4() {
> +	esp_gso_check esp4_offload || return "$ksft_skip"
> +	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
> +	esp_gso TCP4-LISTEN TCP4:10.1.6.2
> +}
> +
> +test_beet_gso_ipv6() {
> +	esp_gso_check esp6_offload || return "$ksft_skip"
> +	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
> +	esp_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
> +}
> +
> +test_vxlan_gso_ipv4() {
> +	esp_gso_check esp4_offload || return "$ksft_skip"
> +	setup ns_set_v4 namespaces network xfrm vxlan || return "$ksft_skip"
> +	esp_gso TCP4-LISTEN TCP4:10.1.6.2
> +}
> +
> +test_vxlan_gso_ipv6() {
> +	esp_gso_check esp6_offload || return "$ksft_skip"
> +	setup ns_set_v6 namespaces network xfrm vxlan || return "$ksft_skip"
> +	esp_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
> +}
> +
>  test_mtu_ipv4_r2() {
>  	setup ns_set_v4 namespaces network icmp_filter xfrm || return "$ksft_skip"
>  	run_cmd "${ns_a[@]}" ping -W 5 -w 4 -c 1 10.1.6.2

[Severity: Low]
Can this skip all four new cases on a kernel where the ESP offload type
is in fact available?

esp_gso_check() treats a failing modprobe -q as proof that the offload
type is missing. However, tools/testing/selftests/net/config builds both
implementations in:

CONFIG_INET6_ESP_OFFLOAD=y
CONFIG_INET_ESP_OFFLOAD=y

In that case esp4_offload_init() and esp6_offload_init() register the
offload types at boot and there is no module to load. modprobe only
reports success for a built-in module when it can find it in
/lib/modules/$(uname -r)/modules.builtin.

If that file is not there, for example with CONFIG_MODULES=n or in a VM
booted from a bare kernel image without the modules directory installed,
modprobe fails. The same can happen with a modprobe implementation that
does not look at modules.builtin, such as the one in BusyBox.

beet_gso_ipv4, beet_gso_ipv6, vxlan_gso_ipv4 and vxlan_gso_ipv6 then
report "not available" and return $ksft_skip, although the software ESP
GSO path could have been tested. This does not hide a failure as a pass,
but the coverage is lost on such setups.

Could esp_gso_check() use a second check before it skips when modprobe
fails? Looking for esp4_offload_init or another symbol of the module in
/proc/kallsyms might be one way, but init symbols may be gone after
boot, so is there a more reliable way to detect that the offload type is
registered?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798466594.git.julius%40bairaktaris.de
