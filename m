Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238744;
	b=rLr9IOU93jXf0B5KAzoKrf9Zjlqs9wA9nR/uViDNkRXd1yOKlZqcHxdnYa4FfhcgQhPa
	 qvZeYyawKzhhWonRvSlYEBSE0D8WwHui0WzmHyGs0y4js8LFa2KqreOn71H3PX+az+gxd
	 8zifVYGhCuGu7ZsbVyts/1cIZuxKoVfLcQy4SMIa7eSyuPItDfhNXPTG/cqI06OeGDXe+
	 1xu94UKlMG7nXn2VpSs/iohg/ALiyOCjNYN0ajOhAnX1TMDsCYtQhDTkjkn1ZlMaY+dRC
	 mAcblRH5vvOBTxs0yxNVmLXCCgE67I/1MXVT/nmGQVlhfVcXBlnEVSQEyE2k5euaAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uOPyX7xm5sFDJLwGQLGjOjWs+RQFDAIrCd5l4GVQfYs=;
	b=sgEPzmTYeGnCWZCtFNRu6fVgXhz5kxJrOU7NZcU7O8g+Vmvnb+nLscZR7OcZ2qrtnU8E
	 215uWfnHEWwBT1XENvdM5CQ4sjhew2RZbrGW4s6y+D5pHRnT4Ye7JN044un18p5EWjTH+
	 MLFOdD1jRbPv/y48Ghvr7ZFrBWWLgWbquOajkG7YJfn0ck2xe3cwy+TfApeanDde+381V
	 U/pSMhbFsmVZhRtzKNBx6yf+ioIto4JUx4UdkQiD4D3E2f8kxITo4nKkf+YsT7ND6yuV4
	 N2TBQKBky32pRZ8u2t5SmNQuZjchZGd7KiRgTRL72CY9bx3pdUHztXGV6vvquaJAreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUir6t8q;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06FA606A33F
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 19:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06FA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUir6t8q
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a1a96329cso4681197d50.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 11:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238743; x=1796843543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOPyX7xm5sFDJLwGQLGjOjWs+RQFDAIrCd5l4GVQfYs=;
        b=oUir6t8qFQcu3FhLFkgbH+nYrX2Gdp/4A+otJpYTT9wNLf27CdABB3ti+fc/jEHBKn
         /jFbMCGWeR4Ol8GgyMzhO0FNiuGWiFCHN339ohMiUPSqXlHqkj8Jd1XvUDj0PUId6XEb
         TYQksoMq8SgWFHZRxwLqnpz8UX8ZONvgg/W0pt4D6QRQquLdZ2Nxni0Y7i0gfKegLx3F
         rx2Hu9SuB+BMbJKEZWf6sNc3Y946mRABXtGLcKsOfxtQoRsl7jNztF8V9TclU7rwwV6R
         whD8eHKAIa4XF3j0QY1/3EAAPNmOh7Wx3874DO/gc5f3WMnT+ac2orXiMgX0rEs51C4j
         ONQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238743; x=1796843543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOPyX7xm5sFDJLwGQLGjOjWs+RQFDAIrCd5l4GVQfYs=;
        b=mHP2xDJCzjvVdxOcySzXZ0ZNFVizEONdCtmtL3YMGPWrQv+BuG+ZzkGZR0tZ8UBnvG
         fKxPGFVxrn0EdP6d7Q0Ba+ryQnNivNUJtWOqaKSIOACnySh0P+w1QoEozOq+o9xKrq4j
         V1+f+IJo5iS159SZf6h7loLdfJajS/lDvMG0j7i/0H34fVz18YgPKS1UqXnHM3qTv3qs
         ZlGDurEmaSqGfCgehPNds9SsvMSlA/uXxqnhhVNBzl1EbhjXqn4318VTd3jYGlk4y2E0
         7n7EPmONkYtw7Xw6XBNswDCyXfAis/CXjIpcRUX0ViB4PBE+YbcJ3hOBfjm3OXvJIm0o
         ccOA==
X-Forwarded-Encrypted: i=1; AL+hErGRBR0R7PREF+8yO+Y5ViQYMOfZmfcWwUozpb6MZXacZ9SnTdhfRA5ZtLCqpK2vVoBzsKwW1SCfNMKdrd5CIgc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QvG30bRTbvH1zJvjqMdkN/7iJHaMNKVCYp+R8e6XpOpwS5H6d
	vivlITJhACAinXBJASXXwKTaBT7qzYZ2fTac8zPRVpc7JucQMJFClKnw
X-Gm-Gg: AZFdTZd3JB2Q/VZqZ/9jzJ0Y0S5pAmEqIDjdl/3TZtkPmHWzP+hkX8unJBtf1mv1r8L
	d7LBs0EJDSJht98XOerzsWl3m5bMN1uvIkkn47UTviOhKe3nX9xH1PZ+Qtrqr4k7CHo+8X3JDKy
	bgJYNJkB9P+XwKS/NMHp0WBlWdesJQ1BMy38Lkkm0QtXjtH3DEGNLs8eC6SvWtEZLfkEusDn+GX
	ZXu20F5YKh67f5VVIwVCuzmXEbFRBv2ThhEulwNmkasOnB2RA0bI7F8uPrByFKZlVKArF5sYYgI
	YecfC/kaOQbv8rqwnW7OVQkmjk37zp9iUNrbFf3xS0r4u8Mx7j3Jb0URGmIjebNVIwc2tHDscZU
	gPwLhQjDKkkyk1PD11OBmb58FIju5hgmLyZjDwHS8rDkfZLgRLog9pFH/x9CDomQOcYs4jpyRaf
	JMaUBmlNTQGg5IDabW+cBSS28XQR4I2hJkEET2bLMgyhkxqAbTzyiv41hBK6OFQeE60b2QQj5aX
	GUFulpN/vRp5v7FRJj8BJQ3WIv9hihUG+YYzSj31MtqSby3VlHIqXA0PwSasT/fRsYNDNyMtD8c
	WiThnqo/TOBW8QqkZ+phWMJPERpaSjS/ZQ==
X-Received: by 2002:a05:690c:9b13:b0:8b3:47fd:a021 with SMTP id 00721157ae682-8b5204dd365mr176033867b3.75.1796238742775;
        Wed, 02 Dec 2026 11:12:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201ba5absm163240967b3.4.2026.12.02.11.12.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:12:22 -0800 (PST)
Message-ID: <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com>
Date: Wed, 2 Dec 2026 14:12:21 -0500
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
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Chuck Lever <cel@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, kernel-tls-handshake@lists.linux.dev,
 linux-nvme@lists.infradead.org, Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chuck,

On 12/2/26 13:51, Chuck Lever wrote:
> Do you have a long-term plan for KeyUpdate for hardware offload?

Not yet. Today the device path supports only TLS 1.2
(tls_set_device_offload() rejects other versions), so a TLS 1.3
socket always uses the software path. KeyUpdate in hardware needs TLS
1.3 offload first. This does not affect the proposal: it works on the
software path today.

The proposal keeps the door open. net/handshake does not depend on
the record layer: it derives the next key and asks kTLS to install it
at a record boundary. For a device, kTLS would pass that key to the
driver instead of calling tls_set_sw_offload(). This needs a new
driver operation. I have not looked at what the NICs support.

> The only concern is about dealing with mismatched tlshd and kernel
> versions with regard to KeyUpdate support.

The prototype handles both cases:

- New tlshd, old kernel: tlshd checks the DONE policy of the kernel.
  If the new attributes are missing, it does not send the secrets.
- Old tlshd, new kernel: DONE has no secrets. net/handshake does not
  register with kTLS, and the socket behaves as today.

I will coordinate the attribute numbers with you. Attribute 4 stays
reserved for your DONE_TAG.

Martin
