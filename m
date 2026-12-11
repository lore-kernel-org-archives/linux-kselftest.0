Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962947;
	b=erwKVtpOKA3PVspVV3SOKI1I6tdlWRlmr1rcepS/LYdpQCi6yDlj+G8WQ2fToD99s8D7
	 8QZgFT77dVFzv24TvM7P48/2Sj3XCq4uQSsNC1iXAtsIwYqlMTf+t4ifBN6i/f2619VYR
	 KZDN1MyHvd2cxa1oB9T/iLB+sMnJlMJdmfsuZDKnBMVGX/OBciXmZRK96I+QK50771Hj4
	 liN9yeW6B/7YNZOeOTD4MBEW931jg8/i2sZ/Y5LHQbPCEAOXGEFao2uWr8Sc1jf7JFz4V
	 xF+uWkiHfLk7XqAp2bHWpuOnjavRFPibToulyCqs4QEsRnmcpcaGgNHKM3NwiDzxFpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
	b=T/QBCkKIVZCUYUni6sh1OUqHStUsTfjeJlNGGhZBX+EBjLslKWDFDHE/5zSppfKBI5GY
	 Fl4Ns0DVq74r1U1RNYNiBwaB6hcFAYXrxboALEy/ywsRjKLSRp+Ngt3Oy2Ng/Vv3eUCZf
	 GY+m00yz7Ax+4o0PO1h8a3XgjZII9B79Mwa8xcZp4ek8Wcb+RjnQVnbecgSxtUCd53ujg
	 VpsSCcSiNW6slkGtLw3Cz1UW2sTQjwl2xDV8b7zGApBXDZ2Q25yAqKApwp9HUe7u60bEF
	 liLZHwRWaO0nM6gzvY4E6KzVpNVw3gu1AfNVKFUkbUfQxEJwBOqg6gvQvkEQe3GmGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC6C606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 04:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso123800137.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962945; x=1797567745; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=Iz2INOaPB9elBbGpkRe/l4ehsLL4ZWmWmSZGlzR9av46uheBrcFNfv0tuGXcGifspD
         xki3xWTRKAGSwot1fOVR/49CZR8ktCnMYdohJ29b1wu6MdWWWhtSMGIAdrY6ecFHTCi4
         Y/I+TraWgxF0DQhk2tming00TNUg0xxuOQtVCzOwRv/0/nWYUecKaUJN1pLqXrtMV5mZ
         ZpqOTcHJqSm0W2ntyatgpRWrnpRBA3Tuc0jbCZXflTLAkoEcCRlyIjL/IEWXCFvNds4t
         I4D4ik+0C/7lOpOtDd54MuuzAr4MtA4WqQSSJDxROKuG+XsKtnn/Tz+3ftndxB1kNxJ0
         +sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962945; x=1797567745;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=e0JwSSqtiUIu0molpaph9aS5bY2bRAbDlLyYsVKPmrPutnx+hMTqdeaW8yTMNzJ1CO
         3njYmx2EAvKqvNA/JyOHfRIFLNdYSl22yuGJiMZIfWAKj8rvu4ji2Szqn910UJ956AzG
         QIIy1OylLMclhkSowQpoT0lvaC2XKk4bhhDbT0qR5RfIgMLxnAHMhi39nvPM0E0i3oCi
         3vjPdSpfpK7bdkH8IMStCkp+38238Umq3cULg7QYS/RKdEwKzI2oL9OnBKxAOq87RQBp
         WPTqdEWO+gNoLw+KpiLQ8ANx9nmjJBOjoKfuy8FooQlPSkYZGtA5lwTRB8kqRum1XHOu
         g6Ew==
X-Forwarded-Encrypted: i=1; AL+hErFYt6VL8lejzDKuZmKZIpP4vtzBP2WM1hN+xrNZKUrLWjyjFYPf5I7E5m6e1y+J29y3kMl4FP9WziGZEbxrdnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL9Kq/Pl6vGsE+9soK8aiH4IlM4TFNGFBpnMBfeFQOgaduIa+a
	MhGXusQqerJymwPliekkdCVDh58JMC5T7UveR/4x89tD4yEaUxqBBcXH
X-Gm-Gg: AZFdTZelCKZXrckHYVL6HSIbDqujosxKt3yNPoQa3/h9qNLHyRn+4r+MB53WubOk5se
	Q2qkq5ymm57jeqrYyKKrN4RBBT6PXpTzZBvWjP0h6mgqjiED+5XTGfX/Iip8V1cVEE7YViyuYkI
	z9v31sLZ5swjKtiLqkvchsazQVaiOPrCg2gF4sB9r40BiGhiqNPs6v8s6atHOkQ8wXLz/1yuciQ
	Y+2CZn5pVBZbRJ6sxcYIP05PqFFyYkN1nWJxXWIEKUO2up50OaTB/UbAdTQGGJOKapdgPUBWxw4
	w3HvyLxwDRBgM1omwO4zuffLds6SpHOA3JrQYaj3liaLe/VjQfrpuWC9G1g4kklD4eDBbYwvON7
	OseS0BjwfWvPT9/0uq0+i1NT7xXVpz3YZRip6vDYe6LpkBxR53o48OklPACmQtsivk6VWrA6HOW
	iJQ7kISD9g5Gjcey336LBLRaA1QYwOF+g/cBYK+5HUqhgqwDrxrAwwRhZ7x3mq1CrV0Ji/J2vU1
	GnF5k+2i/Dfqpr/bRQSBem/jSpbnSyyYUsbfHr5t3kPEe+5zYuqfwsPWJ0PY2njhlhS5PVgD5CM
	d6lQb4UlWjJCEhzUqDnFPH2FGN2QqcQqKAbmAKvKZutSJXHoqHWr5HSGyJoLIUENSC5hnHy+Lpl
	Z0QSMHYjN0/10P5Nebd4HI7U2j+sEmniDMgc=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr1194981137.2.1796962945399;
        Thu, 10 Dec 2026 20:22:25 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72e4d60bsm576996137.8.2026.12.10.20.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:22:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:22:22 -0800
Message-Id: <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Jakub
 Sitnicki" <jakub@cloudflare.com>, "Sechang Lim" <rhkrqnwk98@gmail.com>,
 "Michal Luczaj" <mhal@rbox.co>, "Mattia Meleleo"
 <mattia.meleleo@coralogix.com>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev> <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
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

On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> them. How about disabling only strparser here, and fixing the bare FIN
> case with Eli's patch? The rest of the table is not strparser related,
> I can resend those fixes without the strparser parts.

Can you disable most of the sockmap and keep sk_skb/sk_msg only?
