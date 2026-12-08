Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756178;
	b=3gWhmAEXCYAu+k7suWnUKualTALCfliAHS9jxjoDd7dnpkXZTCas6hG5y0O1QSfNgdXu
	 Rk8mBwYGA3tSle3o6QO0VNJPtsx+d+wvAvVbRe72gerAwuDgpug8F2EhQCtycBI0KhXAz
	 wVIoHYwsz9PwC9dQQEEbydsRmlcWRaSmAu+9v0XlH7aHjBnRZ15OajwP59FGFAZssxzPS
	 zjBRR/5tPkBfB/wvEiDS16K2lL4KjSW1IVg5rJq95y27FCgoOQUza2MIQxkWfuXrcBUid
	 KNxrksYT3VqEMxtH7nKmp8wQFBKi7L/5LinWLRYUYyRYccknwurdUXRM1h3OBUu2t/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
	b=Xa7s2t82G+eM3i1eAQtbxk/6hG/ofxNXnUkYJFQbYz4LlA4DuYWbjaXcTzU33NJJ/7XH
	 qP9Erz5x0HZotewd8tTv4RQdHUf/k9xk5Vpu5YbVToqxuUf0oHNr26mHoDgT1IcpwhGj0
	 ZOytuv0rlHqkUNl9AfiVDOk7V8x3coRpRddugKGZaUH4fBadb/rRDIChZNtcIxg5Ae0Dr
	 /pPF6S3+ShncZVjXs5v+q2b8+RP88xAWnlJpwIc19MO6myCx/Ui08NajIJmKCHoOu60V2
	 GV4h8E/2TWHAc7hPIrLLK4a/Yayho3WOfng7DuX5zORkBlmsYYv5vj71567tr3SCNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A7B606A33B
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A7B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921e7e4b493so2087896d6.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 10:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756177; x=1797360977; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=tu3pqibwGXgBJTfPx9RnsRyBxzWTF5LTgzeHXusxzX/6KqpGjHpqI2OG+1RwbQa0cB
         wBKXyP87jD9fbxTkJV1D1MHEPK4mz6GbTHchmZwbyDzDQx2oZAd8M26yAwWRd/JQ3imj
         K5wZna+6nT7PKm/SvcUAogFAdevbOv0h+72JXjKBhNd5AbRpK/TnIkHgrzwXxGXTwQsg
         3neGdXeI+ibn1T3HBG38Raub5DMfMSVbJddYWWyadmITo4MpgMCIcAbTDIruE/ZILS++
         /N2kBENGXSpe4gQCOfktRVXOVjVHk27Kp+vn5l/UOlymMsGsE98E06Gd+LjLZiOXjSzu
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756177; x=1797360977;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=1kt28j9LJv+6WPmPDrhfRajPeD9FpRGF5WYyhpaWv8Q4URYmEXQ3RN3IB2uFPO9Gcr
         AKv/8Vklk3MvGMqg4kOgioFC77SHjwAMBhVneA4dyBDxjhPkmqoeUe29+dPsUTTe9XmR
         hGBWQ8148u/NFOPCI2ffeV2TeJCzjIa1SsXTRm3WBB8qiftxM/1DlEuNF+qRx5zg/z2A
         oIDAvA3a6Ye+tsUCH5fByT/WvaS2hxaJxAnsa7oyY4NskvrzsZjMCIlfXHuehp5mUq0V
         wmvryZJE5uoDt4B65bmW0JD3pY5x5xcVSyX+f4hppkX1ETpzy76mt/WW4vmB6hm+9neJ
         2JAw==
X-Forwarded-Encrypted: i=1; AL+hErGsDTAnp/e5L01vLOVDi65ZzGT/Y/9yygUV8sknFMaOjQ1OxBaqyAGzjS6zaDmK1Uw9SJSNMPCAwD65Ng4xHIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjJnKdkR9vBTCJczfOxyu+RzDYq5pzet+EoJ9Qvlmw+k2+h6cz
	yLH7pIv1cFQKqvcJtsPJ5+5i847Gv+m5eb8+vPmJzCNqcsgpWf1ap58t
X-Gm-Gg: AZFdTZcnLaGAog03mbk4V53yEvpAu5KXDFtlskmBfGsfX172FHFeCoRbeIaHHSdEhk2
	WZ4A9Bx5Hm6QiYdKmjOGS49ZljNkrSZzmuUyBJWpqMXOCJAX3/PYT/qK9Cv6LEyQ17ok5q0jdKS
	b7DBpv85PFpsoCbRO0CvlX1n1hu+4CaBYA+PIX9CpTlRNJ3Ow+RAYMsZa25QtacTSd5fwUtieJR
	JZ4hs1kWDz9nSuwS0NvT0JVxDCH2EVVJWX+rKjnlWnV/HPyRJf+jocMj2a3UuIJMfXeYhoXg9dE
	RIUzM+3/gk+aHnqG9w+QJxCpB6gdzIpDmSXuhqJbSAtssdRNuVsBpNS/OVZAE/Yykj7kkVREMkV
	QwxSFzMbwvO1XBirQoVUZvSzpCIkuFjoduSzCz3CX5NucYp4odVIRN7YPIkK86ApZ0RXBLjKeCH
	5qrCjkPRKXnsJelLXYWkG6e98N67SIhT1tUfhleuyPKQboooxCASaVD+u5691iiR1zF3b7sxWuu
	uO+T3dqiHEP79I0vk8Fvrjcff3fHZINR/kQHfGC1dAwAlQY1u+kB+tva9bC5cmflkBueqanqm48
	+NqzXZayYrLK4DEEAw==
X-Received: by 2002:a05:6214:3102:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-923c3710a57mr143256d6.46.1796756176681;
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:a36a])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm1451936d6.40.2026.12.08.10.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 13:56:15 -0500
Message-Id: <DNFKWNVUALC1.3EI4SK8S4ODWK@gmail.com>
Cc: <patchwork-bot+netdevbpf@kernel.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <andrew+netdev@lunn.ch>, <bjorn@kernel.org>,
 <borisp@nvidia.com>, <cratiu@nvidia.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Todd Bert Freed" <toddfreed@meta.com>, "Daniel Zahka"
 <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
 <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
In-Reply-To: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>

On Tue Dec 8, 2026 at 12:32 PM EST, Todd Bert Freed wrote:
>> I fell behind on keeping up with later revisions of this series. How did
>> we end up with ip6 extension headers should be dropped at the sender for
>> all transport mode traffic?
>>
>> The commit message says that psp_dev_encapsulate() doesn't correctly
>> walk the header chain, but says nothing about whether or not these
>> headers would make sense on the wire or with the rest of the protocol
>> implementation.
>
> ip6 packets with extension headers don't work with transport mode psp
> sockets was already the behavior. In other words, nothing that was
> working before stops working. It's just that such packets are dropped at
> the sender instead of being transmitted malformed / unencrypted.
>
> Initially, I thought to fix the cleartext leak by making extension header=
s
> actually work. v2 and v3 went that route. But it quickly became clear tha=
t
> this would require a bunch more work, probably not suited for a net Fix.
>
> We had some discussion about it on v3,
> https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdY=
CMfjFnv1Q@mail.gmail.com
>
> The drop isn't intended as uAPI. ip6 extension headers support can

My interpretation of the selftest patch is that it is asserting this as
part of the uapi now.

> still be added in net-next. The selftest(s) would be changed to check
> sent-encrypted instead of not-sent.
>
> -Todd

