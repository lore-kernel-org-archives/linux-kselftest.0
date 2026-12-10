Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919627;
	b=J1IEeB7lHI/ATGr3v+pMNOrdMTgPlf8ki6ur4+3IgrzN7h1iW2P5LZshLUtDHCY7XldR
	 nlm5Se2oB96msvVnZeuKNmmHXcAOKqHzmkRvp6xzRE9+DGurCTD6hJYmJ+cfoen42CYO9
	 wdbi4BLvZq90qsTGCjFDmsO6bByhqzuUYWIiGUpSma64k3eEl2qCyJBv2rlQr/dt+HRHK
	 tsebMQVQNJG+rHU/VRMesZtFpg+BX9X/9cQ/0pyPhBWo4PCqTGOqY79Td1QzcyfrA3vTM
	 ojN25Bo3ur+NP38Cz/NL9TwPeG6rkWeWSEI6lZCi6+cTOQHqMlh2+usoWQs5nBpT2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919627;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=orD7vUe+CcY8bqoA00eD+KOx0t54pdzv2mYOVu8JHbc=;
	b=TEHqMWtEnDwzVb4Lc7vOaSxLo13fP1ttR2thIyooJkAxNOlCY5UivmhFDOjph+9In6uq
	 Ro0UiQllSgOtAZpEZfFfQCTX0miyr+whvtlJe/UXbZwKK3iRZXXbo748DIm1KG9eCqVSL
	 FqwNOz9MtAPvM5rAHU5D/OmN6dgOCpRudn8c5HEgaIH5kwIp9hXbbLBtOJNE1NfoEajju
	 OnaEaSmnWDX3SQazt3IZNyrEngvIIEhT9VaGkW8K1n5473OPlaTk/Z2Ub94n4msERh7TK
	 c+wA33I00kNyd478aEcagtRdthd1NKgnToBPJsJJXNC3pxy7FKlKq+nQnzUps3f4AIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b="Gzj9Za/Y";
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=OJrrGdAo;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90817606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 16:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90817606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=Gzj9Za/Y;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=OJrrGdAo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1796919625;
 bh=orD7vUe+CcY8bqoA00eD+KOx0t54pdzv2mYOVu8JHbc=;
 b=Gzj9Za/Y6HTQwMPlWZV2q6ToJGBaZ85tHR7DjcWoBjE1PA/TFQwOrXKLxEhOMbYTI3s/2gPGr
 /2Cxe3B8wt8dGkx+oBtgxDiP6vF898PBiCWtjM63TP1lBKauWIUIxjetbSq59QbT+JiDwyDrod0
 ozAgemnN8Fx9JnyOiWz5J3k=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796919625; bh=orD7vUe+CcY8bqoA00eD+KOx0t54pdzv2mYOVu8JHbc=;
 b=OJrrGdAoHIimM/r/i38mLqT4hAAER0NE/CDddxsiIf/DUo5qA3Oen0gaEIdNJmoAD+MTxl1B4
 0CECQZ7RlsWDKAdQQEqR2Mli8yQeWosL17zGrv95NOlONJUxGkS7cdYAN3VQev+Njo+YbOY/DT5
 TSXcsC381Rrilf6h11Adj3c=
CFBL-Feedback-ID: 6b1ad146743f1561de569f0a:1f8462e2795bc1de838a1231684a93f9
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1ad146743f1561de569f0a
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.50
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Minxi Hou via dev <ovs-dev@openvswitch.org>
Cc: netdev@vger.kernel.org,  Minxi Hou <houminxi@gmail.com>,  Aaron Conole
 <aconole@redhat.com>,  Eelco Chaudron <echaudro@redhat.com>,  Ilya
 Maximets <i.maximets@ovn.org>,  "David S. Miller" <davem@davemloft.net>,
  Eric Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,
  Paolo Abeni <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,
  Simon Horman <horms@kernel.org>,  Shuah Khan <shuah@kernel.org>,
  dev@openvswitch.org,  linux-kselftest@vger.kernel.org,  Ilya Maximets
 <i.maximets@redhat.com>
Subject: Re: [ovs-dev] [PATCH net-next v1 1/1] selftests/net/openvswitch:
 terminate namespace processes before deletion
In-Reply-To: <20261206092927.2282478-1-houminxi@gmail.com> (Minxi Hou via
	dev's message of "Sun, 6 Dec 2026 04:29:27 -0500")
References: <20261206092927.2282478-1-houminxi@gmail.com>
Date: Thu, 10 Dec 2026 11:20:18 -0500
Message-ID: <87ld5x9kfx.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Minxi Hou via dev <ovs-dev@openvswitch.org> writes:

> ovs_netns_spawn_daemon() records only the PID of the process it starts.
> A daemon such as socat with the fork option can leave children behind
> when cleanup terminates that PID. Deleting the namespace name does not
> terminate the remaining processes, so a live child can keep the network
> namespace alive after the test exits.
>
> Send SIGTERM to the processes in each test namespace and use the existing
> bounded wait before deleting its name. Keep the sweep before deletion,
> while ip netns pids can still find the namespace's processes. Cleanup
> remains best effort if a process does not exit within the timeout.
>
> Fixes: 07a9e3975039 ("selftests/net/openvswitch: add SCTP flow key support and test")
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
>
> ---

Reviewed-by: Aaron Conole <aconole@ovn.org>

> Testing: all 19 registered OVS selftest cases passed in a fresh guest
> on a reused 7.4.0-rc4-virtme kernel and matching OVS module. The suite
> completed in 155.074 seconds. No matching test processes remained
> during the 10-second post-suite observation; datapaths and named
> namespaces were empty, and the OVS module unloaded.
> The userspace sources are from this base plus the patch; the kernel
> was not rebuilt from this base.
>
> A controlled real SCTP connection reproduced the cleanup defect:
> with only the new cleanup registration withdrawn, a forked listener
> child remained alive for 10 seconds. The fixed and restored copies
> drained the namespace. Natural withdrawal runs did not reliably
> reproduce the original intermittent leak.
>
> AI assistance: Hermes assisted with diagnosis, the cleanup helper,
> test execution and this message. The task was to clean up processes
> left by the OVS selftests without changing their forwarding tests.
>
>  .../selftests/net/openvswitch/openvswitch.sh       | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/tools/testing/selftests/net/openvswitch/openvswitch.sh b/tools/testing/selftests/net/openvswitch/openvswitch.sh
> index 21444657a04049c293ad8b875f89602eeb9218aa..01f1f56608147caeecc3c40614fc4a156cff1e7c 100755
> --- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
> +++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
> @@ -68,6 +68,24 @@ ovs_wait() {
>  	return 1
>  }
>  
> +# Called indirectly by ovs_wait during namespace cleanup.
> +# shellcheck disable=SC2329
> +ovs_netns_pids_gone() {
> +	[ -z "$(ip netns pids "$1" 2>/dev/null)" ]
> +}
> +
> +# Registered as a deferred command by ovs_add_netns_and_veths.
> +# shellcheck disable=SC2329
> +ovs_cleanup_netns() {
> +	local netns=$1
> +	local pid
> +
> +	for pid in $(ip netns pids "$netns" 2>/dev/null); do
> +		kill -TERM "$pid" 2>/dev/null || true
> +	done
> +	ovs_wait ovs_netns_pids_gone "$netns" || true
> +}
> +
>  ovs_base=`pwd`
>  sbxs=
>  sbx_add () {
> @@ -160,10 +178,12 @@ ovs_spawn_daemon() {
>  	ovs_netns_spawn_daemon $sbx "_default" $*
>  }
>  
> +# Called by test functions dispatched indirectly by run_test.
> +# shellcheck disable=SC2329
>  ovs_add_netns_and_veths () {
>  	info "Adding netns attached: sbx:$1 dp:$2 {$3, $4, $5}"
>  	ovs_sbx "$1" ip netns add "$3" || return 1
> -	on_exit "ovs_sbx $1 ip netns del $3"
> +	on_exit "ovs_sbx $1 ovs_cleanup_netns $3; ovs_sbx $1 ip netns del $3"
>  	ovs_sbx "$1" ip link add "$4" type veth peer name "$5" || return 1
>  	on_exit "ovs_sbx $1 ip link del $4 >/dev/null 2>&1"
>  	ovs_sbx "$1" ip link set "$4" up || return 1
>
> base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
> _______________________________________________
> dev mailing list
> dev@openvswitch.org
> https://mail.openvswitch.org/mailman/listinfo/ovs-dev
