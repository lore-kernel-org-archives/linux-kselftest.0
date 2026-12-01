Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125687;
	b=o5vxyz5E+a85Ap0dDugopNJwVXG4e1C7Ihxsta+6huYzg0xkOQNP7HMuZSOpVLh4i8UG
	 tL1dMeO6UQPhy/cd8OepJnnsFOl52tkKUfihFyfrRWjgWxlRT8kjVbJJ0J+eWRW164rIz
	 +HbbdSc5J2YCU35mWtmS68dpoCiFOzmnHZF2TB225qK/E/RWy6l2cUVPCFzZ2ONDy7SPc
	 7y1+osjOL7Zpnoz+ABnPU3XMFdzvuD3498UfVW38dwfgjqbOcCGIs+66xuaT2MBzCQQmo
	 INeWv5d4KYVZK7774eqltcqXA40VNn+XTXa/vHXe045wnkKfBOmgiWUTiUgY0sy6OAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
	b=s2BhuZOjPA/eYoo1+aT0BZsPFX3qzwF7dIgE6aWnX1x/pfhBDHNxMHSpHFGRCV53+9bj
	 H3OP/69G/ONovMhrla7Kyw9EEu/h+z7Z1Oqtm8m4QOIM3+6n3CIzpGBuAUAj6PV1isIz7
	 xqvsU9YI8zyoKvJ7BPj8P0xQQ1Ta5rNSPevGv/vbdpk6brjm4Zsl6Wh6K1dhZtlajkzL/
	 dgc4Pmy3iz1gKfv8amFIpo/4xSsgr3Wnus7Z4IP7tspO2c0yV+TvJGhgDq4mqoc9vs9Yq
	 ud8Cu7o+/OZm9MUpN4FMI6O0hEYENjEW2adNpNZEClsYlDvw1ta1ur6K4YqqKVpW53g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oohNB5Qw;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B7D606A327
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 11:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B7D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oohNB5Qw
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67eb1a27e56so33292d50.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125686; x=1796730486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
        b=oohNB5QwKLDReXAtNg8hUJ8RRDp3RnJ5ML8bfSzA+eDE672rx3yZwzhcf5is+2sE+F
         spSlNPlsxM0KVfn2ZvThNcfVQ5YVjgfHT+mxufoJm4cH589RVbBViOLtZXKsAuiY4AOo
         rCfEms/f0wzFmHqpdw5C+w/AkzhuPeZLlIoDiS0Qs3Wi04jaZEfK11kyVLMcLWEXPAgT
         KpEl8mxUYGbfto29xlK4W+saNYTbxFUtsUfIqKYs5OKRN/aCuUz9sEYAmT/5V6xrelrt
         4oo7e4RLJAUoIRVNN4HUhiUxDSHpue12FEY3ABvh+nYQdtOUduYwmQgpFqOphfKs1lLO
         6aWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125686; x=1796730486;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
        b=Dpkql5GFoSy8w2KEVE5/K24L4v3SIYq1AtnIHJ1cGeEYYOcpssgdDK+PRb49kpE3LU
         vInhGHOtkYuS98vR2blnxJktGGjewTw9Ac5ZhulhuOI20YOJS4ZAFbOb9M6nqFZigm8d
         03e/HG1a9n/pKvRImZBR8c8bvhQLLU37dlgXLTfkZ2FlG8JUeEcFq2zBH/ZwjDl3gq88
         hUHZpnzqxHWCywRu5NmydqzCDtdAv12WUT31AoTSTAHRj/FrBhYUzEFknyDyEUhydmEL
         rZq0OzbgWRTcWvEkz+xpU/7CZ5Cnc6g3TS60C/vbJvRr6mp3PyeKUOwzhmm8kiE4Seu7
         tl/A==
X-Forwarded-Encrypted: i=1; AL+hErG+q8x9LYGHC+lYzHCIptTcsGdppWNMS0wVs484zuyDND9CPqw5LgVfA+g71mRFtJDyItZSVEsptNoWeH7z1Sg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Yyp7fGTcNyFI4Ebb5km0u/Eo5G7E+LHCU2WtULkIVBDzMEnDX
	2Klvf6tm3X2dba+XPQqH0Ye6vp+nObr3cStAkzucx6afMJDsAj1ozb6X
X-Gm-Gg: AZFdTZfB92nAWA4fiWHnuXAZdpBH+9XehOMm3ZXvXFOGrxdPeME6Q+elF6i+busKBjb
	t4FbGdR17PmoQweVP1E8ifg7vQaicoHbgtWp4XgIF/twu6rmiEiIf4wa7kfQer2v4I9rof1Wncz
	TaPtqfSppWRMJFZUP7AHGAPq8/SSm5jKky/Bx+V+0YQfoGauvx3PzDsQJnqaavyki7xYFCvb9iY
	YiUe7igVYOZzX720TpbFJ19AP7jUEj02z0B9RjmVeoG/QPugcQ2VwphGMbw014IXuZBwdcDU9kK
	7vj3wDKN6yBBCtOsp74rQLuCVgv9260fxwf9LfHwEZPAoHFlsOtC9QEebtqnXnsCucTO+XWl5rc
	gyp0E/qVY8D279juhDUXxCtQmOivIQZ5FOd6tjrl4EbzmhWvFvMriWIi6+xbv9L/aFqq/LVU8lH
	rPIBq5lR001DG/mxX+Kg/lZAfGJJSadgilpXyxHCMXPwBMypNbwBXi2vebqP59DVRHgsKI9hNOy
	JVibERYd5X/sJ0Xlqthpr/X7ixAzjUrjYO0kuTu4JG56tTbF4Zp43QChrY8q4cWX8sLiNwe/QS1
	3mXDiZHgmfu1Y1zaOrWt0rJKlWkjCzGiuw==
X-Received: by 2002:a05:690e:4393:b0:67d:c305:ca20 with SMTP id 956f58d0204a3-67df441f410mr12118865d50.45.1796125686626;
        Tue, 01 Dec 2026 03:48:06 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm15845495d50.14.2026.12.01.03.48.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:48:06 -0800 (PST)
Message-ID: <2228d9a4-4c13-49e9-a29c-cc89e2734de0@gmail.com>
Date: Tue, 1 Dec 2026 06:48:05 -0500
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
From: Martin Belanger <martin.nvme.dev@gmail.com>
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
Content-Language: en-US
In-Reply-To: <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

I hope you are feeling better.

When you have time, could you say whether the case in my reply above
changes your view on KeyUpdate in kTLS?

The series is not only for kernel consumers. User-space libraries
benefit as well. A library above kTLS cannot count records
precisely, because the kernel splits and merges the bytes it writes.
It also cannot place a KeyUpdate at an exact point in the record
stream. With the series, GnuTLS or OpenSSL can register the traffic
secrets when they install the kTLS keys. The kernel then handles
KeyUpdate in both directions, also for sendfile() and splice().
Without the secrets, nothing changes.

If the direction is acceptable, I would like to post v7 before
net-next closes for the 7.5 merge window. v7 drops TLS_TX_KEY_UPDATE
and addresses the Sashiko findings on v6. If you still have doubts,
I will wait for your review and not post v7.

Thanks,
Martin
