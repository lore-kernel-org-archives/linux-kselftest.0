Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565237;
	b=V+nv6sSou7b8Zimopw/rKJ721xCdZR4Y2k0Y5yM1EO/x54E7s9hj2kcDok0dufKoTMm9
	 GsyPJLCqewrAnp42kMUtXcP8VaD7QD1g6kRW69hDFKryuhJQ5SIsNqvX1IQxOvAf+opYR
	 6jqleXHMeAfUmVXLx2ufoRze/cWr3lVwM7QQroA/5vJ1z0giGUBthteHOCVeOPgzdjCCr
	 h1ZoSkqynijgMTaB156DH1FrZbbt/KZHTjS2pfI8iSlTFuzRUQJm3rihRRpRCZki4SIUL
	 r51K57SoWBhkM1tX6LqdusIjQT4OF66pXBL7r8OTREX81OeUL6RoXEMYuWNjuwbWcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
	b=WfBTWRfdQfdYv1uSS20jeXDqG1aECFxzralbQpwhWMLqtRLlH1jR/ajHcUx2q3V7amTJ
	 AZYDhb3fKHCbZ7/zWSPG9AIIohuK9V62Ju25NLZ6Eq4tUAMWleau0lxE/64srrNaqHJr2
	 LKmSApe9+68jq7r9Kv+S/FU6V1Jv8eZDG3wshAOEZslYA8fTQFg/2cm4d+xnfF3i9VkQu
	 jPkcYDXYTL0gwykTiNIlhvtBq0zJJw1syX2EHLOxqfU1UbCK165tf3jBr5Ipkh+4qXyfQ
	 rigEC7DZKRXSs4Sl/vLzFZCGQ9KYMpu+HJiN2/KYeoRiXop2o+Tbdz0PrIQm7T9qblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsxcQ1rx;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C763E606A69D
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C763E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsxcQ1rx
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so9905855eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 09:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565236; x=1799170036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
        b=WsxcQ1rxViFXfV605vh9Ntd83BHigMVt9CudxTfGpOUwsrgVx2CLuCVqsf3lqaeF2g
         T04iH2d6uBkEonmXsTAGXt6sPiiF9VFWR14On243YdSoDU71rqxrafsqdMhVynsepc04
         QKbcm2tm3cwZePENO602JuktQZdlPL/CpLsBMazW9YeYfLvnBCtjK1Z82PObXB0DoUm6
         ocdTcrOZmLGWloDVfWvyTqEySOkpl7CaewE1l0ZX8EMJ4tqmJWSPwkZgvqmfgZqkFeg9
         kPpgNCwpZsVvRejTPDhirg/DepT1JZknVnKa+Z3pZza2LiB+bKcjVFlXrBZPyHWJQ/A0
         up6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565236; x=1799170036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
        b=tAbbKB0f6ronEuTx0uVjTCVSQz/JE4da543vvRy+5Mn5iZOC6Ox9rWXkXP18aBnPEq
         jpGT9jByEKU7dhbM7eQy/zrNshBUGVjmy8cfokuXwZ8/Owx13W/Y/FK+a1ZpO/8bz41u
         tudGlarGsHkMGdHlFePDPf+fyvhUeX7lw9k1/eWMi86d8QuP8c3DIYn/m9jSRjlAvasL
         4Ejec5EYnKdZZb+nDiduUO1zvOKBdjdwxTNw2BAF2iropTxc1IagZDkBAqlP7Gqg/ByD
         NqFG63b+Pqjza4bArNuPp3EaMdUzFL7xcQkWJMx38q4SANSPYbB3Hj3tTagToNvVC8mE
         Lozw==
X-Forwarded-Encrypted: i=1; AL+hErEbPiH4uP9vjDkqdFNJFDdWZwuPhm9W1qqg0Jj//hSGCQ5o7Yc8gO8/CAoYyu3yAdm+KNVj4krdmcC6egEPO4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD8qo4FStbMuJRzKUgyvWqQYBVGWfavevI7b4/QWBStBegrNIn
	/QuFNa6xlU+iLKL6159ILELx1Kuv97YkVAN20svL7BVL1n/UK3wldTfg
X-Gm-Gg: AZFdTZelfdYO38RhhM2onIpocx7y7uM1IY1enLmP9mbujgycZI9/WQsbHIk6oAtFCk3
	BqLIaZDe/rrxoK2sI70Dwh7nyr5y3YJIkfm7Slvif8U4YoN5NzU+aH0qBk7ko4kCsMSYqTQCVu1
	pYpg60nL9m4uK1pxxDPhM+bWjYI9b+QDmQ8Gfbd01uP0/QeVGVUqaIvAmF69gyPOyBTaTVOHhBP
	qx37WSAtwhrNwlKQblJGGGtZ8/GcP62fzc33fnmuaujwyYRxj7st4GjgoZfPeXvwh4iXfC6923H
	ryN4Lpx+Z9GlrLnMbQdd7uDAuRwpnQ0mk3fKehVU5i50reJljp1D+V9so9umFt11BBs8CRNgbFe
	AC15pHYIUrUTKXJ4N8IEI1oKgh6NugGUphacIF3m4eOuWsdV0jip3V4yV7cOFAJSmsUKWYmDVx+
	JF1GFcydzCQjnb0HocBSIZZ7j7TUHlMlmTZB+0rwlhoeQ10I+79GFHMFLggpZTKs5B1Rz7qY3js
	NKj9UyDK4MIaMPqGFXlouW0SUjRMhJGKYnz7HtUmWVQa5w73Z3G/UbOMbxnm4qGhThkEpZMCA48
	NOMNeVOgao4VrW2AB+Pefw3gv3PukpVitEkqCwSwO/MoyT6oAkRiKXZnJbuODAI0hZU9WPlkl/m
	+K1+/x3Dr1/xo
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr30262434eec.16.1798565235715;
        Tue, 29 Dec 2026 09:27:15 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79038800eec.15.2026.12.29.09.27.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:15 -0800 (PST)
Message-ID: <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
Date: Tue, 29 Dec 2026 09:27:13 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while
 XDP is attached
To: Valentin D'Emmanuele <valentin@devling.xyz>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-4-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228224107.3297441-4-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 2:41 PM, Valentin D'Emmanuele wrote:
> XDP_TX and XDP_REDIRECT turn a CHECKSUM_PARTIAL skb into an xdp_frame,
> which has no checksum state. The receiver drops it for its incomplete
> checksum. With XDP_PASS, after the program removed the outer header, the
> stack could accept a wrong inner checksum.
> 
> Turn the peer's checksum offload off while a program is attached, like
> GSO. TCP with XDP_PASS gets slower: sendfile() by about 40% in a KVM
> guest. Completing the checksum in veth, which must come before the program
> moves the headers, would cost sendfile() less but send() more.
> 

I was wondering that the software cost (as you noted) may be too high 
for certain use-cases which may work fine without this fix such as 
XDP_PASS. Should this patch be sent as RFC?
