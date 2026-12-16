Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409301;
	b=FQErmLcAhoRJxaN7Ywh19+uh5P4tei+XPLhcCbq8CvQ8gO0ik+gtIJ6TuHnITyJSY6fJ
	 +n+9yYL9M2XMmZrfn+ZAmzzrrgX9czVB7m/BLO8vjQRhd3TdGxdIymx/3KsRaKKdhtlS2
	 ASygYUxXb42Rfv+txeZ9ULlFrqXGN/ASHu2//dQEncVLjFSIsS+2zTiN+MXvFONHa018m
	 kbIRGgs7ySSZXuxFY1sthIFodoAu+uGMHwvQBvowzOE4EXOOoNO3mu8YEanUZgwtFjVG/
	 qIcVfBGtXpkXZMgql4X+eIdOx4/fvtdQ+4Xm7ol9Qw0kmW17zfK7iKlhrPaMD39VTuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409301;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
	b=0Bg6ROHkFSUv5XdGT6Egx1udMfjxI8zdlnHvd4CFe+XkQBo5qr569dyWdB51QJV+tvOZ
	 5CsntT/PVOeXkZfFgMKh0X2sK3qmRj3BbImG3ZaP/E9yMMV6VIhx/YNLKVs8M/vxlZ8oT
	 BpNqxDfQlnbexxh5oHcHdqcviHKOcFkn+ZxZX+rxTGskQTGhssaZB9vK52kJRonxt1SC5
	 iv5P04l4GXHWeO4sEPE8Z24hfMrWLVTYthDa39b6gKc6/9DMbYzzOqUjRmWmP+Wbvn2BC
	 Hhx55B3uUwkmnXTs4Vd0H/c1BxsiAVJBScxJ/Mw3vu3w4Y7D3/5rlhdlaJRjzolxWuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IALCCyq4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ASUvQxt4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB5C606A320
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB5C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IALCCyq4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ASUvQxt4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409300;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
	b=IALCCyq4nvE4jYyPf1S7LuM+IN5gmDVgLd69LBn19P4+XrThpRa0c/46//0LctozcMt0Ff
	dlGOmzuwnN53+uugmDYdropb9UHCjfgpbOemc4I0at46BIw3ZgvTF30TInyDuokSAuW426
	bozKwMbtNijX28rKgpZhwnaKdQvsMNg=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-395-fj4xnhqlNq21cpji7ARP4w-1; Wed, 16 Dec 2026 08:21:38 +0000
X-MC-Unique: fj4xnhqlNq21cpji7ARP4w-1
X-Mimecast-MFC-AGG-ID: fj4xnhqlNq21cpji7ARP4w_1797409297
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so1119812f8f.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409297; x=1798014097; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
        b=ASUvQxt47xuUKLqIXEMtlfkd8vsqu2N1TK+s6bV6aKXPEx0DLOKbEOkn1QKoXqSHtx
         i9arJ2EW02K7y8hmFpxgiPVMVbv62NJcgqSG1grMNRr/S3WblTTwHvfhpxijOtS4RRMs
         iJhbzQFKU/4Us/vxxWuKRTU7pYJSihfhHHZwpzkdNHSyAejiwDNEWu6D3eRdy2H+frgN
         BO+b+RYG8Z5OScaual4N2NLlkqeC98sPU0p/tnlYiF48hq/UOkMy2J4TCD6IXR3eZe+4
         b6oH8tsRwNJARR7BYRyuwXKtmFVUwyrIYBJqFQEF9+noHeaDwuIqSunop7VJ2ygF0UDa
         vBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409297; x=1798014097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
        b=1bZoW24VFM3RgMp0KL22q00RL+YFsEvedzUep+8y4H41woAJNbGYmPSy1Zm1Tq8KaH
         n4h//Abfnqq+pQgKg8/nhELUsoh9k/iEQfK+vk7/NgC59hgPBqi+m6XGL78XOBTYRQCS
         gBTeOGxHZFn0D9stgfVX/FPcacpVoARCcj/liUzXf+0j8jjAKe66dg60I9ie0JheJ6iI
         Swws1vf1uBxwqeZWaEiwBT7nklCrhD2uOldd9wKnq4M1mmjmUQ+A4PYa4A00pRm50VPB
         5h0yk6V9/nYme9DKgIDv006Z91e3FFr4USbgpjtTR3wIImLNyayz6jrKjr3HoRLn29mV
         IiTQ==
X-Forwarded-Encrypted: i=1; AL+hErGVnt/haxfNSCCrAPdaLFz3e0+bSE5B53CHaODlsGf3FQKsn8eOzYDHotgCgI6HNexAOawBK7B2Jpu5oWsO6Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBnh984iY0jqGDZFi6n9QlV0ssbI9d2MsewVKegT6DfwfzjPmV
	CYfa0zlb/MQhgCnMfyysTBaIaadE5qZgiXKDAZVch/WSyIOQsq7Ogc2vxwytFEt6W/B6WDSkHM9
	wWVHTaryJEKNDiejdBfgS0tiSPnYZtXR/zzM5/ikjJ5tnehjXvIlG9wuzlYxtUJjatt0aag==
X-Gm-Gg: AZFdTZcW/EQdQdLVusWWedIOoEtcapJGolKHHxIdxdl1K5Ssj8mdSil5L0TcUlInHp7
	lvVbcIMvjfuJoueq94B5gkLTb62UxRc0nlj6gznNtGTVyKNxtzojsx7No/31q04KIp86TP+L86D
	c9pGy2Vs/CkAWRR6yvqz5gk6pSZEFdZzsUNH9+CJEhqxJj9DTT8OR2eTWpHuoD+ov75rJc/NPZH
	fsk0o8imRGSB6oen00BbfxHRDGRVoE6GKdBJ+flvT5TytkooffDhkvKcxSCF9aRqOGYpctRxjjn
	CkGRTD4MjktC2upRBzCIZ3dx7N3nJw6xu+VaD8H4b6jmATFWzuRV9X38xfzP54qlMHKgcyaDYay
	FhN00wNjXtfq8OU9NUyN7DFfymHPw2or8GxETwnKSQuAYHkoRr2WqPVbh4YR1Zw==
X-Received: by 2002:a05:6000:1888:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ea7fc2c5a8mr2312627f8f.43.1797409297060;
        Wed, 16 Dec 2026 00:21:37 -0800 (PST)
X-Received: by 2002:a05:6000:1888:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ea7fc2c5a8mr2312578f8f.43.1797409296546;
        Wed, 16 Dec 2026 00:21:36 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm3899393f8f.27.2026.12.16.00.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:21:36 -0800 (PST)
Date: Wed, 16 Dec 2026 09:21:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
Message-ID: <ayJJpnvh_J6aNBVl@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:51PM +0100, Michal Luczaj wrote:
>Test both SOCK_STREAM and _SEQPACKET.
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
>index efa36f56d8ca..761751fd8413 100755
>--- a/tools/testing/selftests/vsock/vmtest.sh
>+++ b/tools/testing/selftests/vsock/vmtest.sh
>@@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
>
> __test_loopback_two_netns() {
> 	local -r SOCK_STREAM=1
>+	local -r SOCK_SEQPACKET=5
> 	local exp_rc=$1
>-	local rc0
>+	local rc0 rc1
>
> 	init_namespaces
> 	shift
>
> 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
> 	rc0=$?
>+	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
>+	rc1=$?

 From LLM reviewing:

- M1 (vmtest.sh:1091,1112-1115): The SEQPACKET run binds port 12345 
   right after the STREAM run. Two things make that racy:
   - The old listener may still be alive. terminate_pids() only sends 
     SIGTERM and never waits. The vsock bind table doesn't separate 
     socket types (__vsock_find_bound_socket_net()), so the SEQPACKET 
     listener can fail with EADDRINUSE.
   - The wait for the listener doesn't notice. host_wait_for_listener 
     checks ss | grep ":12345 ", which also matches the dying STREAM 
     listener.
   - Effect: In the *_fails tests the STREAM listener never accepts a 
     connection, so it is always still alive when it gets SIGTERM. There 
     the race produces the "expected" rc1=1, so the SEQPACKET check can 
     pass without testing anything. In the *_ok tests the same race makes 
     results flaky.


@Bobby, @Michal Should we wait for terminations in terminate_pids() ?

That said, this should be a followup, so:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

