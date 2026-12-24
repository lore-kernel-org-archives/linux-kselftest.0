Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106555;
	b=Qy0CAYWsKb7dUOQlO/awqVIJue8WnVwE4sHosS8vMosG0hy51OwCkZi9aovsAHvOdhm2
	 SwA1AfKpylYDHF7AGbV+5h3WlYWjX14digxnxZDWegvVub/pUfFtVnnAJlsikSKYLvI0i
	 qIkvainwgPaGRm7mVW4fH0DyRJE6KT0GQWxmw0gwAHuWh2n3QXQ3bNkxajwSLU69kBOME
	 U2OFpQHn/Lm/YYrc408F25prMbeyD0bxMknUVdENtlh2MlrvHX2AksSdvBF2ZVHmUEhii
	 UPOtNqoQh0kwY6FC7vK0eC/KVRrFPUR7KWhkZ6fQKBssZ4+vlXUKjT8YJSc0doSzzxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q9U576UYC1tNu+OKxBeTzdXlucsQBA+mWSND8egPX0U=;
	b=tTaSYkvxUmoxKmb8PE6b8NYo2TjvnikF/OznTwJ9fsvJFKh/DYdihUSxq/K9OA8jkjQf
	 O+/KszBwSu3kHHdR4HCmqT3WXzFJcSnFjkeDvomOXZyZFM9PKBoJw8wri1TZ4QX7lpMj/
	 IOfWuZsoF0EVcZMX7uhbUE+d5TDOxWauMWhFfY14iUglQtRIaIriMifIfLqO04qs9ibWd
	 EgqlVEh+1Rg9dS2JcXqPb8pmG882SvXgvogsWaFlm1JQLQkNxdGvmD65Q5ZtpNI5feopL
	 E5nJxGRIClIAIZ/47Ptsdac6eeAgtstf7yU7oOpXdkXc0Y0RMuxFB/btEoy/8xq52TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3D4asM5;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB4A606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 10:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3D4asM5
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1705885b3a.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 02:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106554; x=1798711354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9U576UYC1tNu+OKxBeTzdXlucsQBA+mWSND8egPX0U=;
        b=s3D4asM5ZAFhHn5G1c3qxt6VsdAwSUIK4SfR2gRC8BBMTHLv91pidD15d2Lg+MSfA9
         A3xpRmg3vQnr/BQvu+uoeUQWDslJMDrOAGtWKOTBJFr+CiJCWlD3AvGHKOWwCt4yKfMk
         R4/W1lfV02FUxq4GZAF++IwRD5lWGefp4RrKrYghr8ar+mIJTrvqaY323Rtc0X7uX8wA
         0iYzYPd7eznKtTPjle9RHvOg847iRTxGnC2QgVFBKhXIUKxPQkA0JNJ/bYK9WqUwvS1B
         8i6FchmaVzumF0hBBlfKZlFr2LeJx5+VF+ZVAMNCr/XfpAUakuMQkdu1YhZajaITCBGx
         YXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106554; x=1798711354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9U576UYC1tNu+OKxBeTzdXlucsQBA+mWSND8egPX0U=;
        b=zC41CzWhf+HJt42fClmGHJ8LYeDDPozYyUYFHg8wU9IDLM+L+RnquTMkUQ9EWsDUaw
         xrnFg9d+ovrKKgcYgK8j6q06bd2p6ij769Y7lv3RnrafzJozOKQGEZiXYgy6YfXILzGB
         GLFRXUGhy4yptjOTyX2UWGmVTGel2v1jPya/l4SzGmFF8BnDaMFrelsIsDqTiaEpngD9
         /k1xKC/rWYPiRhPkoYIjzQTyyjmoDkxtrb4iSPSz64IFwlk0t9Qbdf2HRXAkAlPpDtaz
         fZtqUKSowYNhN7gcqFyzqraYJvN+XGN7aG64V27gtB2u/t4jZNqw1x94hqR4NveRNzA1
         QTvw==
X-Forwarded-Encrypted: i=1; AL+hErEzG3W/DYp3oH9WCXZ13bTSjA4F8Jh+cBPHnSe3yNF27CTGtPHuyG/6Z7L98sJNfKdz91mLsN1seXNP2BmFPlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9m2idm639TBWB4LnmzrunvWd7PsnYuFsBPjGxK8B1sUaslILq
	5JhIy0wCwYNJvDY3BHKzn8PpbzgNU43po3O9fv4Qux2et1DhFM/AoH2f
X-Gm-Gg: AZFdTZf44eNmJTQ2kqTtGcAKIdCBLJeqmMo+UkrxnLIlIiLaAQ5t5zN0sFIlmDEqxmI
	VnGSnxqihfQDVZjeFsZGPqALN8a3XOLLfux0nlPKURNePHPLPS8ghPy9JsD34tdFTXx7VlP5ENm
	pxmmeNS3aLExFIhnw4YkGwjW25aWTAmU3ZJQKKbmoG/gh/8gwhTFuAkwylD9BdWXNltilAvxKGq
	Xz2YbHk4kfiIjOxQrV+uiHdU3W1VFpzkyok/8iRP/pxUBwvM5ESrnUHgFlYLrNL2rZNO4g9U5Iz
	ug5Nz3TCQyOkowkKuZq7VDQWKIfaqqhq1RLuJA26i94NHmxQiKBl0l8F+4iThhyYOlyYWV3sf1n
	MFzFMwzzf/x/RaB7V/2Tg2TBsV80uCAsctr7QHqdBuKIvZ3FmxECheZj3TPzBdPFWzuhFJPFtGi
	JyojGUCTOvJ0akLonGkqdrLEzg+topg071C7KulUqWPcgujF3xzM2Pd3YwWPqcXFGJZQ42me7O8
	1BmhtBYEUzAHK7p5rNMfOKJXwDJSn+TroHFxUFc+7VC4ou7UBrcKzRQu93NQTsnvejKY541qkR8
	oEoDGINWRjXW52/cAaaiH+UWbdl5IzRN/CN03ClE+E65YGcjl+4cy0SlfoENsw4nqmrqbDwnkAY
	/qXFVBhdbwRspOAARxpEKMfvq5tfCCtM9+w==
X-Received: by 2002:a05:6a00:338d:b0:8b5:f0e3:afa3 with SMTP id d2e1a72fcca58-8f26fc28d5bmr5416068b3a.26.1798106554167;
        Thu, 24 Dec 2026 02:02:34 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm12989099b3a.36.2026.12.24.02.02.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:02:33 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration coverage
Date: Thu, 24 Dec 2026 18:02:21 +0800
Message-ID: <20261224100221.57222-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224092049.38758-1-wangliang.w@bytedance.com>
References: <20261224091848.37556-1-wangliang.w@bytedance.com> <20261224092049.38758-1-wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Wang Liang,

Thanks, this covers what my test was missing. I ran it on net
c7e9456f54e0 with v9, in guests with 1, 2 and 4 CPUs:

- v9: all eight checks pass in 28 of 28 runs, including two with an
  offline CPU and two with a restricted affinity.
- v9 with CONFIG_PROVE_LOCKING: all eight pass in 6 of 6 runs, no
  lockdep splats.
- Without taskset only the cached-route case skips, and with
  ipv6.disable=1 only the three IPv6 cases skip (2 runs each).
- Without patch 1 of v9: your three new cases fail in 6 of 6 runs, as do
  the three old ones that should.

If v9 needs another version, I will add your patch to the series as
patch 3, with you as the author. If v9 is applied as it is, please
resend yours after that, since it does not apply to net before.

Two small things for that version:

- Three lines are longer than 80 columns, and there is a double blank
  line before ipv6_available().
- From: and Signed-off-by: say "wangliang.w". I was asked for my real
  name on v2, so you may want to use yours there.

The plan for the follow-up sounds good to me. I am happy to review and
test it when net-next is open again.
