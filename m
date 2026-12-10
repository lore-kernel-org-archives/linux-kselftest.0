Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944177;
	b=n/MNiJiUBI93PSIyyJ0rIexjzJPrfx7p3hLUVbDDnfTIKPoDI5bp6sBLkfs2AMMdG2uU
	 1uS9Xjc0WAS1gz1lvHHolbcOoMxQjs4bdbdyc5yCsWrrs3h3jRaqZ+PZjlT3NwzrqrXFi
	 CjyJWElETX+sD80b96cDDIAk2LcP6f8d3V48TQfWLVaVRw/2hoR3FZCcSEoQjzgaUo+S0
	 rp6cjbG/ANsl2lRFt71jjCwnndqIE+pSw4zMI3PiAqkrOgLOyOFNehJSUjQ8GsNc2H3Jz
	 08uVhIRg3TgxNmpFKbRUfFdnqK6Vm+LViCggiP+xastnWP4PaIuTfqBaaN7ozSD0XrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
	b=tRwW5LgDZdfqmQBcK1AVw0Zpg65/E04/l8wLdOE6QN0/YmmZPtvxYg9LpIQN5LHPCRto
	 u9un3ybaFqC+p0WnvnLrPqlW3X4j/6IAtO+qJlhitaR9zs40WlcRi+kznqNtaRFTZqAFs
	 2vlrSZd5GbiQ+S4er2KYrnRXx16iYR4ibp1V+ix+28p+l5dObg/9rvYiGFBKKBTY30Hee
	 I5FaVZw0QxW/yk3cNT7brm8wJCYXNSCjDDRr4TMQM9kWmstTKkMbo8n2DibJ9bodeRE1g
	 EqRG9+Z6reDz53nHJ6/K/9a8BIUEW7NVyaVCqbVBR56jweM+mG6KBB1FwMfXdXVmOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpfwRFMo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF59606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF59606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpfwRFMo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so68835e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 15:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944176; x=1797548976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
        b=XpfwRFMo9SpruUPTz3Dw3XmUUdZN+XvofSaxeqCIaQQK05Vbb0Lfvz/JjSI/yju6Hy
         OYX+Gyq15SMCkoDCfkDpki4ZFFTzHo39q+g2oE/MZS4FeJ60xSDTLesKW7OSf8Zf3WYX
         yjtf5e6hwlZeMTPCRlYqmUMFteFs+pRIZY2jYLiHfKHeuzpBnZZPreXgtA00x1jXkGmX
         U4xzWyBqWJ51brkiN/qzbt1t+sgEiXH34sQVu9RjRfscveYNmG7IHc/g3vPGRkiL4nmj
         wClmLqJZ+Y+/HM1TJySZjZHxa/ycu/1sXxpLkxaH6fCqnf0t3Yp+Lai0AHsoKAYaKVo5
         ew0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944176; x=1797548976;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
        b=NghxtJJu8Fn6wSnXYyzUbZTNOtESrELcYoZBt/1L+C/qplYAGD+bO0ah92TtTMAb3S
         Xcor2Db2vmvmHvxeKQsQEHdwYlWfE0qeYSEyjHeuDKvyiwVyR+tjbSxi92r18OVq9jCk
         o9PxDqiEqufy5qocEmXM5mYxvNldQCbOBE7OGA3LbMVraLjwEP5zebuBlF2Q+zu+XA2+
         7toxUlyb9qgzHSD9qW7CKdDM3faxSGFXoa/68Iudr4o7LHmPACaDVVdXfZGFnmXgQNtF
         SgF87u+QthcEWmoFOCghwdNUchT3OXt9NC/kqF4qoPAAUSU131Tfm/LKgBGnAelPQvzv
         rGVA==
X-Forwarded-Encrypted: i=1; AL+hErEEi4fWHkDuUrwNfmsx/FefQdu3404me1ZtjNxLljBcxkhhhMVxU+b3Kj/Vx1eoWHfKRax136+vA2FlvTQq8+0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D15eQgdkPwisV6oUcWNOa+JCfOPSrGJDs6xE9gzn0Zsg1lqEJ
	7Tj604Jn1ExPDWAGY1JJngbayOagE9/ZMMkXBIMAGupWOt8y6Hu+RfG3
X-Gm-Gg: AZFdTZdywT9lHyrE/e5KUXxZO5ki6IYY+TGTZ1VvayN2L1lKE8uvEbJ264ArdyE2A8j
	iV3S4Rt79jKXvv390OXKkU8CnSal0fH8r8bQYQTbXqBkF1M/GgDCT60tmnY5jLuT1T661AVr0s3
	72XPxNwPITixU4KTZPal6H+I5yjqWfuzZ/oKX3iFdLEG/sHLoCo7/ET+00278n9FyxajS8eVtZs
	fwhCWy8blzGLNg/7GiWHhydKy6tN8SPOKEJJJNdbLZMYb5VBQdQfe6w5PcbdJRAYgCFnATGaem5
	cYpyedeC/VMKRcTDfPGfB6t5v5/Jh/i29CokLaOsUpS+AxiQRX5kFVxQpFuWzEeLMtK3Mq13XR5
	VXKfxHJro5oH+W/O4DLwFMczAPdZEHbS1O/S4UzLcvgj3QniKWejeVA7sgF9YUHANTn6y5h6jmx
	LIwO6k+bwpq2zH+GzwGgtZOjsqIRLNEhyrZsdYgIUuhrx1Ov9k0z4TAQF3WuPLmVv27V7jGhmKK
	c5gXGj9gCwu8atjwxDOl7gop8sOm4Df/avVyvYSfTCLUsbJ3Vhx/+kg4trzrOEvRwy0o/nlJYfx
	BfqqoFbVe0enDGUc6WSpe86nQTWiOB0hGMabDgon4EraZpkKQemIqumZK4Km3xnl5QAvEsqpevT
	qYpIy2b6HVLTANCZrk0xCG6ExvZ7ZfAqg4A7l9tMnciYhk+1bcb1c8jGeFys5M5u5vn1+k/0wdY
	z57NOEIK14BxETKg/NzInz2mgh74L4P/zvPblTnKMWu2qF7PJp0mWM5iLmoj+StujeaKt7
X-Received: by 2002:a05:600c:c10f:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc279e907dmr9409975e9.2.1796944175503;
        Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm6982615e9.4.2026.12.10.15.09.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Message-ID: <8463d730-464c-4b64-9dbf-3d9d58322031@gmail.com>
Date: Fri, 11 Dec 2026 00:09:33 +0100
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
Subject: Re: [PATCH net v11 0/3] net: hsr: fix super-packet forwarding
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-1-xiexinet@gmail.com>
 <179667978591.3307.1766115082988706789@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179667978591.3307.1766115082988706789@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 22:43, netdev-bot+sinfo@kernel.org wrote:
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
Patch 1: I found this in testing. TCP through a PRP RedBox on a
100 Mbit/s path only reached about 30 Mbit/s with many retransmits,
while UDP at the same rate had no loss. This was on x86 with igb ports
on 7.2-rc2. Turning GRO off on the interlink port brought TCP back to
about 94 Mbit/s, and from there I found that hsr forwards a GSO skb as
one frame.

Patch 2: the lockdep report is from syzbot, see the Reported-by in the
patch. The deadlock with a tc redirect from a port back to the master
was raised by the netdev AI review of v10.

-- 
Xin
