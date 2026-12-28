Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427078;
	b=MB2lftCrTuI/pBC7KoJltzaOU63N91TODN5YRbe7ydMr6+50mtRixm4lVl1AenRUL5pt
	 raEL+2NKRg13bA0+VVBbAEYEHF+3ZA63ch6DMiyaX7S9Mg7oS4ztj1fCcOfrZfmm7jFwZ
	 426HW5M0OQR+KKvz2K+O2Frc0dPlvJm4C7Kk0lnxVYDkuh8rVo2TDi2uNLYM3DzYekbL6
	 928ja80tAwbsuea3WrYZlGFmtKnfSWwV2YekD45pblzzSrkZ+fX7QuGmuF8i90Ik+53+r
	 uvJU8wPmFRGMYyY07h3nbeQ6TMqrlHE7zFhbnpzYUMPlQxNmiUnNtIHWP9s6GX8/QHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427078;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/NekJFjYXz8KAuvCW8uu7t6DfcHKGcViwLyYZI6ovGQ=;
	b=nCRcTKWHvmxaPktL/SH6q+1P3f5GbthV1eeB7NEPspsU2F6dbsMWdzI1jg9VHR/e/yt7
	 2CYB30v+QuRjLRkLcc8mXvH1JCcT9We5TUjbMQW3b3DUXbSrT6PC01rwIC6yrhv6SbtKA
	 9o1UQiFwgQzVParyfHDT3dw8S5NANta2C7Vn/yGJx1c2WleK2zpaRi1V3LTBL0QFWdwKJ
	 teBZueZdro4BQ9/LhTsrDyVgb/ctTSimepe5NEeSQLkv9Ov0GGZNUmqHWHSy4nYPcMMDx
	 oB6Pe5Lcxkh9K+am80Skh/rpBMK+APylpPEvkO8/VdDm/6NE5lI4YMmDoPybVtHXrCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jQejfSmj;
	arc=none smtp.remote-ip=91.218.175.104
Received: from out-104.mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87075606A682
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 03:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87075606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jQejfSmj
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ezfFLWm5iKORPML/uDmywNft1Sh4ZcDlJRbOW/2BbR8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798427075; v=1; x=1799031875;
 b=jQejfSmjVvE+spC9bHr/gn7OgwCiVYcMMn7h8EERadCYdem9AQQsBo3hBagksa4nP4+b+FDE
 LF/7ExUqBh3/xBjOzo5405DkAvPuQK2ZjxC58ybqdMpSUZfDMFLCXQbbe8UBjnN3TuOpf3+rawD
 axZ9PB9uqBF8HxVpKdEyCBy0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 85515445be6747bd;
	Mon, 28 Dec 2026 03:04:35 +0000
X-Mizu-Trace-ID: 85515445be6747bd
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 11:04:24 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, "David S.Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] selftests: net: test ping flowlabel ownership
Message-ID: <azHRuFuovIOxmJs3@fedora>
References: <1797976411.203628.10527506025691342066-1@proton.me>
 <1797976411.203628.3302249869825763100-2@proton.me>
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
In-Reply-To: <1797976411.203628.3302249869825763100-2@proton.me>

On Tue, Dec 22, 2026 at 09:53:49PM +0000, Lee Keon-Hyeong wrote:
> The existing ping flowlabel tests check sends from the socket that owns
> the label, but not from a second socket.
> 
> Extend the tests to verify that a second ping socket is rejected with
> EINVAL for the exclusive label using either an IPV6_FLOWINFO cmsg or
> sin6_flowinfo in the sendmsg sockaddr. Verify that sends without an
> explicit flowlabel still succeed.
> 
> Tested in QEMU on 7.4-rc7 and net/main. Both cases fail on the unpatched
> kernels and pass with the fix applied. The existing non-ping flowlabel
> tests pass as well.
> 
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
> Changes in v2:
> - Rebase onto net/main (a229aea7c95a).
> 
> v1: https://lore.kernel.org/netdev/179752922044.186053.14700198201617141523@proton.me/
> 
>  tools/testing/selftests/net/ipv6_flowlabel.c | 52 +++++++++++++++++---
>  1 file changed, 45 insertions(+), 7 deletions(-)
> 
> diff --git a/tools/testing/selftests/net/ipv6_flowlabel.c b/tools/testing/selftests/net/ipv6_flowlabel.c
> index 708a98222..b2fc2908c 100644
> --- a/tools/testing/selftests/net/ipv6_flowlabel.c
> +++ b/tools/testing/selftests/net/ipv6_flowlabel.c
> @@ -50,9 +50,11 @@ static struct sockaddr_in6 addr = {
>  	.sin6_addr = IN6ADDR_LOOPBACK_INIT,
>  };
>  
> -static void do_send(int fd, bool with_flowlabel, uint32_t flowlabel)
> +static void do_send(int fd, bool with_flowlabel, uint32_t flowlabel,
> +		    int expected_errno)
>  {
>  	char control[CMSG_SPACE(sizeof(flowlabel))] = {0};
> +	struct sockaddr_in6 dst = addr;
>  	struct msghdr msg = {0};
>  	struct iovec iov = {
>  		.iov_base = (char *)cfg_data,
> @@ -69,8 +71,9 @@ static void do_send(int fd, bool with_flowlabel, uint32_t flowlabel)
>  	msg.msg_iovlen = 1;
>  
>  	if (use_flowinfo_send) {
> -		msg.msg_name = &addr;
> -		msg.msg_namelen = sizeof(addr);
> +		dst.sin6_flowinfo = htonl(flowlabel);
> +		msg.msg_name = &dst;
> +		msg.msg_namelen = sizeof(dst);
>  	} else if (with_flowlabel) {
>  		struct cmsghdr *cm;
>  
> @@ -84,9 +87,20 @@ static void do_send(int fd, bool with_flowlabel, uint32_t flowlabel)
>  		msg.msg_controllen = sizeof(control);
>  	}
>  
> +	errno = 0;
>  	ret = sendmsg(fd, &msg, 0);
> +	if (expected_errno) {
> +		if (ret != -1 || errno != expected_errno)
> +			error(1, 0, "send label %u: ret=%d errno=%d, expected errno=%d",
> +			      flowlabel, ret, errno, expected_errno);
> +		fprintf(stderr, "send with label %u rejected as expected\n",
> +			flowlabel);
> +		return;
> +	}
>  	if (ret == -1)
>  		error(1, errno, "send");
> +	if (ret != (int)iov.iov_len)
> +		error(1, 0, "send: length mismatch");
>  
>  	if (with_flowlabel)
>  		fprintf(stderr, "sent with label %u\n", flowlabel);
> @@ -151,6 +165,28 @@ static void do_recv(int fd, bool with_flowlabel, uint32_t expect)
>  	}
>  }
>  
> +static void test_ping_flowlabel_ownership(void)
> +{
> +	const int one = 1;
> +	int fd;
> +
> +	fd = socket(PF_INET6, SOCK_DGRAM, IPPROTO_ICMPV6);
> +	if (fd == -1)
> +		error(1, errno, "socket ping");
> +
> +	if (connect(fd, (void *)&addr, sizeof(addr)))
> +		error(1, errno, "connect ping");
> +	if (use_flowinfo_send &&
> +	    setsockopt(fd, SOL_IPV6, IPV6_FLOWINFO_SEND, &one, sizeof(one)))
> +		error(1, errno, "setsockopt flowinfo_send");
> +
> +	do_send(fd, true, cfg_label, EINVAL);
> +	do_send(fd, false, 0, 0);
> +
> +	if (close(fd))
> +		error(1, errno, "close ping");
> +}
> +
>  static bool get_autoflowlabel_enabled(void)
>  {
>  	int fd, ret;
> @@ -245,26 +281,28 @@ int main(int argc, char **argv)
>  
>  	if (get_autoflowlabel_enabled()) {
>  		fprintf(stderr, "send no label: recv auto flowlabel\n");
> -		do_send(fdt, false, 0);
> +		do_send(fdt, false, 0, 0);
>  		do_recv(fdr, true, FLOWLABEL_WILDCARD);
>  	} else {
>  		fprintf(stderr, "send no label: recv no label (auto off)\n");
> -		do_send(fdt, false, 0);
> +		do_send(fdt, false, 0, 0);
>  		do_recv(fdr, false, 0);
>  	}
>  
>  	if (use_flowinfo_send) {
>  		fprintf(stderr, "using IPV6_FLOWINFO_SEND to send label\n");
> -		addr.sin6_flowinfo = htonl(cfg_label);
>  		if (setsockopt(fdt, SOL_IPV6, IPV6_FLOWINFO_SEND, &one,
>  			       sizeof(one)) == -1)
>  			error(1, errno, "setsockopt flowinfo_send");
>  	}
>  
>  	fprintf(stderr, "send label\n");
> -	do_send(fdt, true, cfg_label);
> +	do_send(fdt, true, cfg_label, 0);
>  	do_recv(fdr, true, cfg_label);
>  
> +	if (use_ping)
> +		test_ping_flowlabel_ownership();
> +
>  	if (close(fdr))
>  		error(1, errno, "close r");
>  	if (!use_ping && close(fdt))
> -- 
> 2.56.1
> 
> 
> 

Tested-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
