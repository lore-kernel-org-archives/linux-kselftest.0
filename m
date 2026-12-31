Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710730;
	b=Ubo8FcAFc+MAQGcgOrwmyZJGOKbJxhlEzVZh4tsK8jiNiwIAhfiAjyfbclSk/1KssEWu
	 tuRRZsVkGWlRJYUTs2Ti0fvXZ5WiSHjBHeNA98Bo+A+iWuF6KAXglxLycAaVS5YjkOcfq
	 MY2u50hBiJSOjWIWIP2cfwO2wQUMB1bJdd8nb9r/fpDSBSaV0TqtyFgDH7JuSCOHHE4Co
	 3AOetAbQdkuJctNkPWsdvZTX5bolzRHnxLvWqpVxzrX38fGDKQ1APg6DcfEdEyEgQDe/g
	 2RvP+S1Qo/H6tOKfFgYc5Z896LuEyPjOmWNtp5KO95WIudHF0Z/2Stu6knoL5coZzow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710730;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rBKmoivwmSWYuqU7yV0hwmGsQkL1FIVhYaHdWgELqiM=;
	b=ckYeDq17cUel4XGf78wx/vLod3sTnJqMTgC1aGd9mO8YsGnkFgWhxqSjMkF9RFBNjGS5
	 GOCDJ3dt1IK1KQWb4jVLVv+k2/8jmrLrGlXrE2299HGisiZoi1/l8HL0HTTLsWj/pSDD5
	 v64lLbk0KIx+7w0b6DETtJ7Yqe4PO6edVXTXvz4Mg04JOIYriZQP+Xjnq5Qscy/1U0pDb
	 nluZ+haYxq9pm82vEjw7PJt2MjLvKq3qH1yTgoO+kDWOMnqJBJlTcccPqQIvsCY+zEuxT
	 cXaqu+dU0O/ii98ADeV+/uFJRQIuK2aHVEvYgocY9pljoWAL9ZSX3tHlmg66XozrkxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEsOIsgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BD8606A687;
	Thu, 31 Dec 2026 09:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEsOIsgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31391F000DB;
	Thu, 31 Dec 2026 09:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710730;
	bh=rBKmoivwmSWYuqU7yV0hwmGsQkL1FIVhYaHdWgELqiM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MEsOIsgd14pW8ygQTg9VPuB+xRsn3OGiKD6Qoi53DNmZ7PjOXEN8ofelkIlt2UeJ1
	 1Lf5bNgXCcAYqpmVJz6GjmTA99qBZMEWlnFD3Rw++KQiGrdvC4rN8VzgvlMPLwDGsc
	 xYHXLKR5PfOHC6n4QHbyiM+XQTyfXWaCS9DXVQeNVE8WVrf8bJgFzR0AzP/BX5YAJv
	 Hlh+7wW6NyV5UiUkcVMKfaPnFApNvZ5jeitW6tbbhz7R42OkHqlnKLARWMtMW46XAf
	 Ebr6yrbLakGzm8j6nWDwz6Tw9olUKTLGyEtWGrpHFlce3A2c2fnduKFstKq+Ceh2tf
	 CSBLiMsrD5idQ==
Subject:
 Re: [PATCH net] selftests: net: icmp.sh: turn off DAD in both namespaces
From: netdev-bot+sashiko@kernel.org
To: eva.kurchatova@virtuozzo.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 toke@redhat.com, dsahern@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 31 Dec 2026 09:52:09 +0000
Message-ID: <179871072932.2435140.10061840891737475588@kernel.org>
In-Reply-To: <20261228095209.3787567-1-eva.kurchatova@virtuozzo.com>
References: <20261228095209.3787567-1-eva.kurchatova@virtuozzo.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Setting accept_dad=0 removes the DAD wait, but
  tools/testing/selftests/net/icmp.sh still sends its only ping (line…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the topology
  diagram in the header comment of tools/testing/selftests/net/icmp.sh…

--

selftests: net: icmp.sh: turn off DAD in both namespaces

This commit sets accept_dad=0 for "all" and "default" in both namespaces of
icmp.sh before the veth pair is created. The v4-via-v6 routes need neighbour
solicitations sent from the link-local address, and these are not sent while
that address is missing or tentative. Skipping DAD removes the one to two
second wait that could make the test miss the ICMP error from 192.0.0.8.

> diff --git a/tools/testing/selftests/net/icmp.sh b/tools/testing/selftests/net/icmp.sh
> index 0714e8b34d120..dcc2b65907e82 100755
> --- a/tools/testing/selftests/net/icmp.sh
> +++ b/tools/testing/selftests/net/icmp.sh
> @@ -37,6 +37,12 @@ trap cleanup EXIT
>  # Namespaces
>  setup_ns NS1 NS2

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but should
the ns1 address in the topology diagram at the top of icmp.sh be
2001:db8:1::1/64?

The diagram shows 2001:db8:1::2/64 for both namespaces:

# |           172.16.0.1 |                          | 2001:db8:1::2/64   |
# |     2001:db8:1::2/64 |                          |                    |

while the script assigns ::1 to veth0 in ns1:

H1_IP6=2001:db8:1::1
...
ip -netns $NS1 addr add $H1_IP6/64 dev veth0 nodad

>  
> +# Neighbour solicitations of v4-via-v6 routes need a non-tentative link-local
> +for ns in $NS1 $NS2; do
> +	ip netns exec $ns sysctl -qw net.ipv6.conf.all.accept_dad=0
> +	ip netns exec $ns sysctl -qw net.ipv6.conf.default.accept_dad=0
> +done
> +

[Severity: Medium]
Can the test still fail the same way if link watch or the DAD work runs late?

The commit message says the third solicitation is "not sent whenever link
watch or the DAD work runs that much late". Setting accept_dad=0 removes the
DAD delay, but the link-local address is still set up asynchronously.

Link watch runs from delayed work, and addrconf_dad_start() queues
addrconf_dad_work() even with DAD disabled:

net/ipv6/addrconf.c:addrconf_dad_start() {
    ...
	if (begin_dad)
		addrconf_mod_dad_work(ifp, 0);
}

The tentative flag is cleared only once that work reaches
addrconf_dad_begin():

	ifp->flags &= ~(IFA_F_TENTATIVE|IFA_F_OPTIMISTIC|IFA_F_DADFAILED);

Until then, ndisc_send_ns() returns without sending anything:

net/ipv6/ndisc.c:ndisc_send_ns() {
    ...
	if (!saddr) {
		if (ipv6_get_lladdr(dev, &addr_buf,
				    (IFA_F_TENTATIVE | IFA_F_OPTIMISTIC)))
			return;
    ...
}

The script then sends its only ping without checking the link-local address
in either namespace:

ip netns exec $NS1 ping -c 1 $PINGADDR >/dev/null 2>&1

If the address is still missing or tentative at the third solicitation, about
two seconds after resolution starts, the neighbour entry fails and the test
reports "expected 1 ICMP unreachable from 192.0.0.8, got 0".

The window is much smaller than before. Link watch can defer a non-urgent
event by up to one second, so this needs a further stall of about a second or
more, and such a stall has not been demonstrated.

Would it make sense to add a bounded wait for a non-tentative link-local
address on veth0 in both namespaces before the ping?

>  # Connectivity
>  ip -netns $NS1 link add veth0 type veth peer name veth0 netns $NS2
>  ip -netns $NS1 link set dev veth0 up

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228095209.3787567-1-eva.kurchatova%40virtuozzo.com
