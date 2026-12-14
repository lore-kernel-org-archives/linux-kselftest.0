Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214464;
	b=FJuZWlhfJ0jsuVVcAG4ozBZamr4fewZGnvA0sgYW5/ny2Yw5Woopo6CCVsfFUKtYV3Bx
	 4xLX90+61kmJSdRrCYSc58wA1xDoHwFv8rPReHPbJcegQXYjCrvlgeOBuZXrmNeIHE3eO
	 SAyGBlcXWzoBZwLL6lE+oAQVAR+DfYCmzJSkbc56LLdRdA+a5bmZyXqNd+/OUaCHx5zod
	 UmhZOJ9mNiIAK77EA6Xo2P2VZNKWOBrZhQBWCcH5HcMrzpDU58fW3Xj+rcg1RFHy5faDX
	 gXee5F0uFJsVVU0qdYze4N8nnuPJxCa1vNYNLAL74CwQ3X1fVGz+LCnxlHefoQikoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214464;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DfpSaON7cp2Ip5LNE7PMGMobGTHfdoMcaEiEW+Sf6OE=;
	b=xULbcIAy5X/El9W8zvkNewvZnGBzlLNvYcT6mfDIj3I7Cb9xTcnbNLccKYc5ocgG8H8o
	 rmELWCdgCnNZFEny00E+MYiE8CWpBr9259y5a2+T6va/cj3sYISsotbvBbZuS4mmINsYK
	 VX7istDVg61snRhKV6ocjrf0aImH9LL4T5KDFXkI+hdYVFKkxPcLlQofmIA9CD8ctSxj8
	 gIGbdlx0vxeEmFldNToyelWh7e7ypTNdhnvl2ohYUSkgg9O9gpq6YYFDJHab9LU87pQMk
	 7xjvRWUpS1W/goHIbcPK3ktRP/hDp+XjYOb2xkCZL3XLODtnPH5vptuqPO9s+ULnfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TyQeno5G;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1C2606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 02:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TyQeno5G
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pcnzUGvQXhgQayGoIbGxgIgwzU6B1jGq0WPMBnbieJ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214461; v=1; x=1797819261;
 b=TyQeno5Gr0UjFU4TPpnOalOlLlc3PFITEfhrQI1tHEQDznC5EvQSV1dqRelL/QohAX4LZlHd
 jb00oll0De7RO3CNX8yQ9nvudSEXm5tGxWOP4svIUoTPL5rXHucSY0HTT+aZVUY4eb8h/G1xvxq
 LtgJht4B8M6YJv8soRlltfRM=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id fdce835f898375c9;
	Mon, 14 Dec 2026 02:14:21 +0000
X-Mizu-Trace-ID: fdce835f898375c9
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:14:06 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Stella Stamou <sstamou@redhat.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net-next] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ax9Q7k5wct7X77wY@fedora>
References: <20261211170758.91995-1-sstamou@redhat.com>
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
In-Reply-To: <20261211170758.91995-1-sstamou@redhat.com>

Hi Stella,
On Fri, Dec 11, 2026 at 06:07:58PM +0100, Stella Stamou wrote:
> tools/testing/selftests/net/nat6to4.sh does not clean up the
> created namespace on exit. This was verified by executing:
> 
> ip netns list
> ./nat6to4.sh
> ip netns list
> 
> Fix this by adding:
> ip netns delete "${NS}"
> at the end of the script.
> 
> Signed-off-by: Stella Stamou <sstamou@redhat.com>
> ---
>  tools/testing/selftests/net/nat6to4.sh | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> index 0ee859b622a4..e0e10a8a7e42 100755
> --- a/tools/testing/selftests/net/nat6to4.sh
> +++ b/tools/testing/selftests/net/nat6to4.sh
> @@ -13,3 +13,5 @@ tc -n "${NS}" filter add dev lo ingress prio 4 protocol ip \
>  
>  ip netns exec "${NS}" \
>     bash -c 'echo 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789abc | socat - UDP4-DATAGRAM:224.1.0.1:6666,ip-multicast-loop=1'
> +
> +ip netns delete "${NS}"
> -- 
> 2.56.1
> 

With this cleanup, the test return value will be overwritten.

Thanks
Hangbin
