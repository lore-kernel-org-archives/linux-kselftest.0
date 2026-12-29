Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573883;
	b=JJdmVWnXChkn7slKucccasvBaV+OVcperIAsmaWfX6tba8vtmRCDo9aK3EuJVQf9q3uY
	 mILbvHNZzWJi+YNWdCXX+y896Z0MqKnPG4XDN/0+6CYFIPCayPlJ3Pv8BomYdorRLUIm3
	 ICSg8SGzNcUWHJcsd+6AbWynV6WgTiEZD9j1kZ9/qsq9jmPjHvvDaAgj3n7JgbMtADTf/
	 qPOI2WuhyZTDUXdKTMWXiGLu2FmwpZZycfjrY7JSb4XgNUMVexXfMe8bVVf/yhLVrk27M
	 TjREuK9s0X6RCb8q2amC/OIHSVwyxNYAt4fW8L5W3nXhyT3pKeOECFth3jLpI/dd0gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
	b=br2/3XPZHG+uGPu/gTa7SuQ/BgfjqVD4NtTBEb+Pw4D2guas3nJTlXxZe8ig6kMQ3gIx
	 GcWqWX/BoCfILuSRa1CT7+CWI64sUesYXXN0+87mQOeaosEagci2/soQdo6btOXTKSaXu
	 n9aMKth83lblJ/LnBBAC7OGQh8Tu0pJeSFxSt0Ri0SB3lzVFeANCAixFXe+4MO/WuTWi6
	 liZJ4ZaaBIiN84Vq1uhcgjitDCPtY/Fw48aAbgRJH95dBDfhKnSg71OxkscuG0EIYFTVy
	 YGP8BawHud8Bq9LOUdCXyij/Ew4uQi5PkHD6Ay7pk0bYh0mhT+my/Cm724mPU3AHAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la2mz8W1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7019F606A682
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 19:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7019F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la2mz8W1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d1f92f073so3464466eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 11:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573882; x=1799178682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
        b=la2mz8W1uml7NZeMLmO6D3pZjf5MgJYkrNNnVnW0ZyzWdkr7s0K4XpfHuhOxOmSrPj
         FotZ1VZZHhJP+gk6n8EK6zv2gGeIEjLJ4jgQA7FsANJfUaEgFmMvT+K7edkkdIX0kgN0
         wUqWH9qYSt9QRMJ1kOuVcMDP3G5UrXpX5mflPWdvjUN4+p8xZ3cpdTYzRt+givEkNxfi
         FkWUq3iAZ18DiXiGKuAEfYHrlxYaejZ4MzzCXy73RGUo4oiTXSNovAckAp1gV3aUrDuH
         2HoKO2UKV4T6XHaODWQIuqpRQBp+g7DrFGiIOyJ1ZezKMzeWZQM4zfM/QzZZGWdOaIwH
         7zYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573882; x=1799178682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
        b=2pSZcD7eL9dRl1cLPzP/4lXp+Pmgzv1gayxPYk/GEWg77fo/RWik2NGcuNXDHQaLnv
         fgTgLdM24uN2z1GqGGluT3QYTJdhHHn3VlYPqsiozUdIuy+zggp4qrh7xTnDt94iRGlv
         npaQ4fMHLQKQ0llqmcbYPZOAtekDLNWP7AEookwpu94i2A8xyP556tj5jSZ8dOTEzqVV
         qRXaCOhNgo2vfN/9DMNrJPdDsEGMx9iCmffWbZOZ9USRPtBs7G4e6Zpkzf5epUKYIeXz
         LAT00vnwnNlGj/636IjgSMxJx7Ufj+1DAtk8nB2uHFYGgI0vgxbA3Qn4h6KNu85Tf6xo
         4aUA==
X-Forwarded-Encrypted: i=1; AL+hErFbRdN9CvnnA8BYoKmUW1PKbLhEI2VqZ3NLHRx1L7WNtYjmMsG8x8bcOx0hxipPfU3S4Va+X9YPP18hjIOPNEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgRHx/pl07624gi8zzZPUrL1SRzedXeGCJN4CC7QjEDHpb30V0
	pokuk3Pjz9rr9djW/vLzXsjmZNjbhf9l3rfBti84Nf7i0ko4hTALUxt7
X-Gm-Gg: AZFdTZeuf2umV9+o3IRJyO/eLyXmkbWnJvVxTJDGWdGTlAmXDYkhxQwmMIftJuVJ+m5
	bqZHix1+3nUoavZk0l+7Vp6p11b4KFfutYJRZ0keV19/L/awgJeGiEBJvW6hsZAE96hzfSt0RpR
	HoKb8gB/m9JdKFedCmrw/RfSuKT9/UrqP6SHnKhbO941yKKcXSwZR2ufX7XjI+zjWVQRJQfEf+R
	zunU6RMKByThLy/purchVLLjeBonQuy3mMyaW/QvRL4laOG1i30TonSTT0Tj6i69RuHTMhQQhtz
	0xTtlFnmyxeFr39qcq934nVmL5FR1X6oFyOAMyNkiG2cx65ytad4uQZFw4GA6zXXfuwzJY4MPhx
	guwtjzpn63uaeKhpl448p+P8GTBwT/QrCPwLRy+U8ph3HvnMi6EgsHwrzOPtI1tw4QwrUFKG+QZ
	eDJxWI4dowsE6wKXtlqJ2M052MYN66jAbXhh8AB6bul9HdS3CKDMGdk2PdBiMOs0PnUzM1ORk8e
	X4RTz47quIoRBUCYQ9V+qSdzb4XxclICd9FbGkklcOB3CIwy7A6mVD/VPPwvyhIVPc5u4+bW/Vw
	T5s6kaC3dW3UijEPKcobQLmTKFGUU8NQ/VEmdNTOGLR1zOOQmGjMmmdUNE0kEPZa8nXCmi5rxf7
	6L+08mc0=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr27785457eec.4.1798573882298;
        Tue, 29 Dec 2026 11:51:22 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm95699754c88.5.2026.12.29.11.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:51:21 -0800 (PST)
Message-ID: <c7eee567-abf7-435a-96bc-f640751283d6@gmail.com>
Date: Tue, 29 Dec 2026 11:51:19 -0800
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
To: Valentin D'Emmanuele <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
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
 <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
 <20261229190618.1144434-1-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261229190618.1144434-1-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 11:06 AM, Valentin D'Emmanuele wrote:
> On Tue, 29 Dec 2026 09:27:13 -0800, Mohsin Bashir wrote:
>> I was wondering that the software cost (as you noted) may be too high
>> for certain use-cases which may work fine without this fix such as
>> XDP_PASS. Should this patch be sent as RFC?
> 
> Hi Mohsin,
> 
> True, a program that only returns XDP_PASS works today and just gets
> slower. But with XDP_TX or XDP_REDIRECT these packets are dropped, TCP
> doesn't even connect! And if the program removes an outer header before
> XDP_PASS, a wrong inner checksum can be accepted. veth can't know the
> verdict when the peer sends, so the patch does it for every program.
> 
> The other way is to complete the checksum in veth, just before the program
> runs. With XDP_PASS in a KVM guest, compared to net:
> 
>                            this patch    in veth
>    sendfile(), MTU 1500       -41%         -16%
>    sendfile(), MTU 9000       -32%         -13%
>    send(), MTU 1500            -3%         -11%
>    send(), MTU 9000           -16%         -18%
> 
> send() gets a bit slower, but the worst case is much better. I'm happy to
> switch to that one, or to resend as RFC if the maintainers prefer. What do
> you think?
> 
> Valentin

Hi Valentin,

Thanks for sharing the details, this is informative. But the original 
patch is more aligned with the current design where veth already turns 
off GSO on the peer. I'll wait for other reviewers/maintainers to chime in.
