Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413643;
	b=gBadgi8J6VzmGFLfr1NNG9c+wXDRWjNYB/F1EVRPms9joeDNdD4LxpjRUGM3seWq6hX/
	 tGa1Zf8sseAki+k8VHuw/sp9HfjlqrGNW/RSZ+x8ggLiIi45c2d1GrobY4ll2Xtm+GkcP
	 byPAN5z+OuNc96ymhLieG/9eMFgLbKYedrADDIufYrN2W25OidgoOq7sk3ljrkDermiqD
	 Ifc/31CZL8owk2TcKkvA0FChHGZPvTfAg3hWLL0OLroURq/mopSn4IQ2ZOtiowSr/x5Nb
	 wKkb4tsKBZwlDC5DevvZqrCg07zJbJH7gSOzcTjHnhtSs207Y7qYfP4qw5+5nHX3P+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
	b=ny9eEZAy8P6XCeaLtAnxspFPzHzzmVfbES8tIDn+Uf1UWaFGF1FjZyZ0E4M+cJoDp7+A
	 Vd6bKfKou/v3X5+5M9xDo6xRaYB2WFM3bdXwNZbBMemOSYtPuSxmuQYw6LtQKqNuCJRbb
	 CAi62xNzJtJgpVssbUkZ4vuirhQTp+6jq92LKxAFFi0ta185Q1ai5cjcYIE/2Sa/wn3by
	 DtLRUPoqg52AF3D8iAjkVJLCCtZZKgYVK6Puw2hjNGA26CwgDhST7QmcsQ3uCSpo6tDZt
	 VKB2OmuAcFLFWV+Nk3gqH5y9saDb04ciE+usEryyedihmYO4V0Jt7Bp3DkpOtY5kKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/eI6QvC";
	arc=none smtp.remote-ip=209.85.219.67
Received: from mail-qv1-f67.google.com (mail-qv1-f67.google.com [209.85.219.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BA6606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 19:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BA6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/eI6QvC
Received: by mail-qv1-f67.google.com with SMTP id 6a1803df08f44-921d1820958so32093176d6.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 11:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413642; x=1797018442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=K/eI6QvCyunVPNnfqJpynJah9A9W/QsCuZMXSt2hVpZx0wFv88QVSP42Z80synhM2r
         /bch55Dmz7ImLTJh4jys6sXaQuyoYRISlEVUj4pcNZHNHrvzSrkTs2bYbwcy3/r6BxQi
         lQf8wzTfz3aJACyFVyQsNLb1EVdDNqd8loBut15d+ScagWZZ4Lp1erH5IvdafDFK+//A
         aYEh7NVBns5zQTqb46NwVFdd3zsut8YlrbyLYuyyjtMZiS0z5nto7BYPpReSXdcKu34J
         6+7K/S+hsGNClkRTSYIwtuYJnFf+oEAOOtQ1t0CMs6cXmWaDe3+pIdwBNu8LVFO6MqZq
         QzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413642; x=1797018442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=XzQ29k9UabDc/fDe8C/vCxOxIQYoJT8nAnCEVowZJZA1DzCohrg8508+fHmff6z38s
         AJ9Ab1lBV0E3Bc5Hc+qrO1jubFKlERkc2uQLX4yBuvo+jdZL4BaS6h0Hyk+U6N8XwUQz
         151yGd8r4AmwPIeLYcx6DE+1lvJ5PkbZAOlhKxqA0HTF3EoSfnGUmQ3XPMW+z686xHzo
         194KATpGDlTqpx1fpQ11ezhEhcBhIijvaJonzVut8YQ2dpctPjSjx9nPp2Xa0HTnHrLJ
         EeQgCEYbExmrZd3k8QCGFJCw3IrjNuebuKQjnxNAkLTBpmFXr8RCMcDURDtIy+wKX4D4
         H/Cg==
X-Forwarded-Encrypted: i=1; AL+hErHKra9CzYfMpJVwwf7mLFlQnYh3vyS7LbRa4OTPPCzElL61z3a0oZzQrMjT1WWLz4xp1kOUOmOUXVVsiU3EfyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Azh+be7qHNubNrStHhDwiSxgMUEC2gI/3AzsriemOf0OEV0zK
	drU3MdrGCKjOv6Nwr2t3jVNDGtauDFKByF5BAmTCUpxNn0vyAIf+WZuz
X-Gm-Gg: AZFdTZdaQatDfKlBYYc8FPKv5eqDo1nB+xpv9JseR7sPxPfTiocYK5lOphgTKyEmMCR
	Ehkcvvo3O2Ah7mS6jMRnI4TaL1E3xeAGM2T3/Kyd6X45DBz/lxjylJ5pyscU/vMNzB12F5mshQs
	4QGXVWoNov/5QR2DMnAH/L9sRh7wXapSUO9lK2LQq+1NtMVcuM4NeHA0WUWKEaUPx18DjIRQ0Hw
	G/1sd/uWIKdL7xsILgboKSWv0S48OvL/MoiMOfEpVCc64fOjcP4lNCMHeX+zOgDuqwxEbca+PIo
	IBLUFbtReOnZb9PwKBMSANDrM7pIbmYzvskrmGJFCZiE9hddGjsfiMs+3bKLUxAOkaZaVXcP2iS
	w/HN5jBvXWr8BFM8Otq3drAnmp+slS28aDLU2cay2Fybr5mrOr9Ubx9TNwHyYz2KYVaPq7+Pspi
	eprawZEugcDwYTzzWQ9FfehbbaQuq9Knwkf/mLk82/kyylhZrFJ1sOcb0Zpm98cVPB1HM5q3HFw
	f6TeUx+sZ0Cs//Hw9dP5vNPU09BKMlHy9WfycC0COEDStumBWk0/EqMoZEqYOmgosoxjmMMWj91
	o02ZE6BTbU7meVVeAQ4Aqvxzx+hemRdmrgs=
X-Received: by 2002:a05:622a:c01:b0:547:9b43:b1b1 with SMTP id d75a77b69052e-55e28256518mr101596481cf.12.1796413642257;
        Fri, 04 Dec 2026 11:47:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm27347851cf.21.2026.12.04.11.47.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:47:21 -0800 (PST)
Message-ID: <53800e01-0902-4dd2-b609-12e797734c55@gmail.com>
Date: Fri, 4 Dec 2026 14:47:20 -0500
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
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Chuck Lever <cel@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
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
 <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com> <axL2iyuw7WxHz3Zp@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2iyuw7WxHz3Zp@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

On 12/4/26 12:21, Sabrina Dubroca wrote:
> This is in (slow) progress, and includes KeyUpdate support, which is
> quite complex:
>
https://lore.kernel.org/all/20260917224355.2288021-1-rjethwani@purestorage.com/
>
> Since TLS offload is currently transparent to users, we want it to
> also be transparent for 1.3.

Thank you, I had missed this series. It corrects what I wrote to
Chuck: the device path does not need a new driver op. In v17 the
rekey goes through the TLS_TX/TLS_RX setsockopt update, and the
device code installs the key.

The in-kernel KeyUpdate will install its keys through the same path
as that update, instead of calling tls_set_sw_offload() directly.
Then an offloaded socket gets KeyUpdate without extra code, and
offload stays transparent.

> If you have time, you could run some tests using those patches.

I do not have a NIC with TLS offload at the moment. If I get access
to one, I will test the series.

Martin
