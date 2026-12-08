Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697985;
	b=oDJq0wzgzwjTMplcwpXplk56qD+UdvcfHDLNNWPAwK33SOfhrrVDU1ZVP6ChTN+ioRI9
	 arfOEMV6SjxGLAyhoLw2ksN1R17lRAMHX/YspbQ06LYH0Xuw9WyyAZHFz9D8yqr109Qr4
	 LVsTNX6wqeiLBB2Gcin76RqLqDvgyGgc4Yf3o0e5jH414gHZXYQrXXkD3iBJEJMXTdAWw
	 zaPnWuSCuy2K7vhJbkzDKFWtwMO4II+6EDnITqgCs3hijOKLkml2kK6FDuLLGCGCbet8V
	 JG1KAW9boghIMsoNSESV0iPAoEtPPsT4dyZA9i6bCThkGvtusl4zlnn+8pMPYF130ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697985;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x72Dahqc+ysFhPTJz3CW3Q184zRjh6GzuJDV/W2J1jI=;
	b=tBTfKRiJrSjcmpJJt21Ssuc/UUsMdR6u5vs8IUFHqr5AhKCjFwaNNusDUDJ/OTyuW74X
	 A0DhkbAW97uzno7hT7UwuSaUiX2eCu/Ksw3lF0chrWag2n+F/+vD/C8HZNTJ7tAIn3br1
	 Ff5FhcrdAe4vsy5T0/Qdva/vXoL7nT3HXK4rmvjF1o5FwDOhZAl0aoLAbHpzN0ZRPzcK8
	 oyQTBNNDXPmBRA8TxRwjLl2TSX/6ZrhIljVlsJ00r6kEsromEsUq1Hyd71JmQMdj+jVAt
	 i3LTyPgbIBwfPlmCQOS6rMgBWPMyOOtY9PHDQQTi42vrXl3TQ9I50cteylui2JlfOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w5EQeDyF;
	arc=none smtp.remote-ip=95.215.58.21
Received: from mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C84606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 02:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C84606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w5EQeDyF
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LreibbROvPHcH4NQv8j7lQkRTI5qvOfeqwO1nhTViAg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697982; v=1; x=1797302782;
 b=w5EQeDyFBpzZiJiSX+Jzow48cQ2oha6dNxjdeFGsAW0tM7+sD+6/I8UC7Z0RteA1aiJk5n+9
 d7PCh96o9IHtpBZDDJ7kI7LfsZN0upCtBTsoE5OQ74083p9SuEYXvBOLa8On/hdhSTxNPIsVA7h
 PLifAFybmWiiSQ3OIVLajZZ4=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id ce6726680af13a6c;
	Tue, 08 Dec 2026 02:46:22 +0000
X-Mizu-Trace-ID: ce6726680af13a6c
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 10:46:09 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: ramses@well-founded.dev
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Bohac <jbohac@suse.cz>, Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>
Subject: Re: [PATCH net-next v3 2/2] selftests: bonding: test that the ARP
 monitor keeps UP slaves when it starts
Message-ID: <axdvcfhi-Bj7EG4S@fedora>
References: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
 <20261206-bonding-arp-reseed-v3-2-fb916bc02d26@well-founded.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-bonding-arp-reseed-v3-2-fb916bc02d26@well-founded.dev>

On Sun, Dec 06, 2026 at 12:24:38PM +0200, Ramses de Norre via B4 Relay wrote:
> From: Ramses de Norre <ramses@well-founded.dev>
> 
> Test both ways the ARP monitor can start after enslavement: bond up, and
> arp_interval replacing miimon. Both fail without the previous patch.
> 
> Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
> ---
>  .../testing/selftests/drivers/net/bonding/Makefile |   1 +
>  .../drivers/net/bonding/bond_arp_monitor_start.sh  | 145 +++++++++++++++++++++
>  2 files changed, 146 insertions(+)
> 
> diff --git a/tools/testing/selftests/drivers/net/bonding/Makefile b/tools/testing/selftests/drivers/net/bonding/Makefile
> index 46d9fede59185..12276c942506e 100644
> --- a/tools/testing/selftests/drivers/net/bonding/Makefile
> +++ b/tools/testing/selftests/drivers/net/bonding/Makefile
> @@ -6,6 +6,7 @@ TEST_PROGS := \
>  	bond-break-lacpdu-tx.sh \
>  	bond-eth-type-change.sh \
>  	bond-lladdr-target.sh \
> +	bond_arp_monitor_start.sh \
>  	bond_ipsec_offload.sh \
>  	bond_lacp_independent_control.sh \
>  	bond_lacp_prio.sh \
> diff --git a/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh b/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh
> new file mode 100755
> index 0000000000000..0676a3ff189f9
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh
> @@ -0,0 +1,145 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# Check that the ARP monitor keeps UP slaves up when it starts after they
> +# were enslaved: on bond up, and when arp_interval replaces miimon.
> +#
> +#  +------------------------+
> +#  |  bond0 192.0.2.1/24    |  h_ns
> +#  |  eth0          eth1    |
> +#  +---+-------------+------+
> +#      |             |
> +#  +---+-------------+------+
> +#  |  sw0           sw1     |  sw_ns
> +#  |  br0 192.0.2.254/24    |
> +#  +------------------------+
> +
> +# shellcheck disable=SC2034,SC2329
> +ALL_TESTS="
> +	arp_monitor_start_on_open
> +	arp_monitor_start_on_interval_set
> +"
> +lib_dir=$(dirname "$0")
> +# shellcheck disable=SC1091
> +source "$lib_dir"/../../../net/lib.sh
> +
> +require_command jq
> +
> +# Assigned by setup_ns.
> +h_ns=""
> +sw_ns=""
> +
> +ARP_INTERVAL=100
> +# Longer than arp_missed_max intervals, so the enslave seeds are stale.
> +ENSLAVE_WAIT=1
> +MONITOR_WAIT=1
> +
> +setup_prepare()
> +{
> +	setup_ns h_ns sw_ns
> +	defer cleanup_ns "$h_ns" "$sw_ns"
> +
> +	ip -n "$sw_ns" link add br0 type bridge
> +	ip -n "$sw_ns" link set br0 up
> +	ip -n "$sw_ns" addr add 192.0.2.254/24 dev br0
> +
> +	for i in 0 1; do
> +		ip -n "$h_ns" link add "eth$i" type veth \
> +			peer name "sw$i" netns "$sw_ns"
> +		ip -n "$sw_ns" link set "sw$i" master br0
> +		ip -n "$sw_ns" link set "sw$i" up
> +	done
> +}
> +
> +bond_create()
> +{
> +	ip -n "$h_ns" link add bond0 type bond mode active-backup \
> +		primary eth0 primary_reselect failure \
> +		arp_ip_target 192.0.2.254 "$@"
> +	defer ip -n "$h_ns" link del bond0
> +	ip -n "$h_ns" addr add 192.0.2.1/24 dev bond0
> +}
> +
> +bond_enslave()
> +{
> +	ip -n "$h_ns" link set eth0 master bond0
> +	ip -n "$h_ns" link set eth1 master bond0
> +}
> +
> +active_slave_get()
> +{
> +	ip -n "$h_ns" -d -j link show bond0 | \
> +		jq -r '.[].linkinfo.info_data.active_slave'
> +}
> +
> +link_failures_get()
> +{
> +	local dev=$1; shift
> +
> +	ip -n "$h_ns" -d -j link show "$dev" | \
> +		jq '.[].linkinfo.info_slave_data.link_failure_count'
> +}
> +
> +active_slave_is()
> +{
> +	[[ $(active_slave_get) == "$1" ]]
> +}
> +
> +slaves_check()
> +{
> +	local dev
> +
> +	slowwait 5 active_slave_is eth0
> +	check_err $? "eth0 did not become the active slave"
> +
> +	sleep "$MONITOR_WAIT"
> +
> +	active_slave_is eth0
> +	check_err $? "eth0 is no longer the active slave"
> +	for dev in eth0 eth1; do
> +		[[ $(link_failures_get "$dev") == 0 ]]
> +		check_err $? "$dev went down when the ARP monitor started"
> +	done
> +}
> +
> +arp_monitor_start_on_open()
> +{
> +	RET=0
> +
> +	bond_create arp_interval "$ARP_INTERVAL" arp_validate all
> +	bond_enslave
> +	sleep "$ENSLAVE_WAIT"
> +	ip -n "$h_ns" link set bond0 up
> +
> +	slaves_check
> +
> +	log_test "ARP monitor started by bringing the bond up"
> +}
> +
> +arp_monitor_start_on_interval_set()
> +{
> +	RET=0
> +
> +	bond_create miimon 100
> +	ip -n "$h_ns" link set bond0 up
> +	bond_enslave
> +	slowwait 5 active_slave_is eth0
> +	check_err $? "eth0 did not become the active slave with miimon"
> +	sleep "$ENSLAVE_WAIT"
> +	# arp_validate and miimon cannot be set in one request.
> +	ip -n "$h_ns" link set bond0 type bond arp_interval "$ARP_INTERVAL" \
> +		arp_validate all
> +	check_err $? "Failed to switch to the ARP monitor"
> +
> +	slaves_check
> +
> +	log_test "ARP monitor started by setting arp_interval"
> +}
> +
> +trap defer_scopes_cleanup EXIT
> +
> +setup_prepare
> +
> +tests_run
> +
> +exit "$EXIT_STATUS"
> 
> -- 
> 2.56.1
> 
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
