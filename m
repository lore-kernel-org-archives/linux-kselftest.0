Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536801;
	b=f+yct7UY6vWikCCTfMDEM+aAYkTrn5+kLLQ8C8DPish2l5xaWoN7/6WuE+RcU2r6gU8j
	 P3MBIKJCUYmt/nsb6jlOpoiei9kPADehg7AHnXTOPErC+1WY72OmlUeKvJFPMrz7p55Hf
	 stx10BmX6V5BSXGV+h8W6+FE61cLCTdpIOpY3X9dVjEjdIpyOqThl571MGPtbV8F2J/DQ
	 ka012DD6eKhMGzDY9DPvA2zXrAiD1wKH5h8PvLWzjFtG4c45Wd99am5V90jRVj1rI2Cwz
	 SHOwlB0rO9grwgCFj9y/xcODbMdmfysuEgQ5e42pQgHSZjFa+QAS0Bn1OalK9MWCQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
	b=D9bwK70+9ZgS6tTDT5aYeZVjCZz+STXLjUBirHOkQNvv4LpGlMuLouuDg/jGwtLGfe5c
	 sT8alsU5AUsNoeeGmaKdbUqCgg6p9m3syf+i230XtOOJcUbn7xdtVh8HLMX5PRjTHD3cl
	 Vsd8didfHvOrNKoUPqjNDI/o2qEdOZj1pDSVGWYkLV4lxzXD6a/tLvz9mmmZuKFABmzwf
	 6GVndIEMUHdNRWjXyt4liuyQh8G5rejnIFHWLSpt+98X5IHgqgqxS2FCS8mNTAEpndWZv
	 GQtSrr8dcQCLGBzoD8kL6ck3crNu/zZTfvCmYhkDbt3ChzotAMOIeDG4BYLzDkom2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czY6X4+7;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B58606A32C
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B58606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czY6X4+7
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f037bc348dso7918105ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 11:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536801; x=1798141601; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
        b=czY6X4+7iBvDi8q4re3Ehp4+LFMQpVhQj7RyMEODy3PxWT48bodDF3cALYPwEoslX/
         jmIEuP7/bbvaZdOBJY+mMolX/mSRpT0k5zbHpVBOyW0djdOrXV9KLQ0+0wcnApdf5ZOx
         PoP5FD9jztyHKRo5jSaIr0d2TtcYA6QiKsGNJbc1Mons2AjlFaKemdZ6W8Q/SW/obXZh
         aI0C9dfQc6CpM1EsQ7c8bfn3ES+dMFFjFYZED8N/0+vzIcUKNr6yXE6RITW6urTTghUV
         HBa71QeuBk1TaMuElzMgzmPvdv2UtZFx3h8YvT7d3u6i3yT8XxHL/DoUTAhj0eJwIVAP
         R2oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536801; x=1798141601;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
        b=BzpQCiiqDQXuuBR3v4IimWd9+j1fxO3/zODXa2334JyeQ9wmfIL3StLLfNK2RYCxha
         CKHK5vX1Uutldc5flgWiu9L9T5jyNgLVhWnQAf0Bvok6AjCJw76Ix1ve55nts0cGQMCw
         7Dv5asT6i4JfxzjkQ7x83BKL94lo82nYzjXA19BT5NQSUsKuycGuVL+WM6GOfugTktAk
         CKpqe5Ndj6EciCtJ3XdEeNcDPvR0smeyueoz595RiR0VsKazK7iJtllVtZ/FQLre4Ib8
         IRbCv+QoZHK1SbjsoYlk1GGS0Zo5G0odlMsQXu4fuoZZA+pu1ZYhhjRXInzs6ntaic16
         rcXg==
X-Forwarded-Encrypted: i=1; AL+hErEaQUfR2azzLiXUqbV0byGYMD1ulx0MAeGusdgcQ7oWHSic6gpN1cVXUHOHVXeKOuTFAsn1MhQ9XkR/fudtIl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS+Bom31WeODwedgwGAqUQW5Z/iY5g/M9qu/wQmlvggX3MQI49
	1MAgLZhH8siT26QDZFTq3X4VEIwk930pOfov5o11bvCRuoNMcccfVAyBLzFfja+dYA==
X-Gm-Gg: AZFdTZe4QXo8D54h5Ne2YgFUEiRPtk5c6q96BWHi3aAd92/Ro81iJrNJypmqYahB0bN
	Bg3dNuJTQMCQg2NEV6TMZONQjtO7zU+xXsLidYXjHepLoV0TTavIG+J2CyIpaVzYAIBFdz5xorA
	kjoMTsjRllQGnWAkQKjCfywK7bXig852FM5VjSSJ27gBxm75UuSUt5pyEpH3hErx35j56fP/gNC
	8iT7/9VNDfQPAlsw29IIJ3kxHlL/cGtUIgGMSqddMt2Q2cZaclEfNA3KRr8v5lrCIGoEgJc09Lx
	aiNwsJpnVQnIzYNplfT/bifI3vu8nIktspt7hMBCdLKBHMuHzUlNR6jVORsX4jPs12ZctCiL5IW
	RZxqkaoxqvTQI36BAcAjbzCibTgCkhLamQDhjy0QYTzvzMGylwa3a9+hcekJpRthGLlbZjUncth
	aJeO9rB1odluvIwpBllVgMLdXzvIxKG23gLG7551j9gGvu3ssR19KgO75ukfeeeDrDgIDiER+0g
	k+EHe98P4cd8ruBdNK7WZtjMwh7M6qHtiD96DN6HyjUTKlbGDFvv0Xa61CapoUexg5GUpdHLn1/
	ODEAfobirU0TWcvMq9bV0XaxrYeta9CMDENntAHHJCVuSjj0QeA9IvfK8Dm0G8d0dc2ef9OU4zD
	f6I9/YZQ6nQ==
X-Received: by 2002:a17:902:cec3:b0:2f5:3767:629d with SMTP id d9443c01a7336-2f5488db7eamr26995585ad.5.1797536800232;
        Thu, 17 Dec 2026 11:46:40 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9d8a8sm80253105ad.51.2026.12.17.11.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:46:39 -0800 (PST)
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
Date: Thu, 17 Dec 2026 11:46:38 -0800
Message-Id: <DNN9M5H2HD8M.1YV1OFS16DH31@google.com>
Cc: "David Matlack" <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>,
 "James Houghton" <jthoughton@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Raghavendra Rao Ananta" <rananta@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, "Matt Evans" <matt@ozlabs.org>
Subject: Re: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar()
 helper
From: "David Matlack" <dmatlack@google.com>
To: "Mina Almasry" <almasrymina@google.com>, "Alex Williamson"
 <alex@shazbot.org>, "Peter Xu" <peterx@redhat.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-3-almasrymina@google.com>
In-Reply-To: <20261211190049.1029532-3-almasrymina@google.com>

On Fri Dec 11, 2026 at 11:00 AM PST, Mina Almasry wrote:
> Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
> a BAR) of at least min_size bytes that behaves like ordinary memory and
> can be safely read and written without device-specific side effects.

> +static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
> +				    void *vaddr, u64 size)

Since this returns a bool, name it vfio_pci_bar_is_ram() so the name
reads as a condition.

> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar);

Let's rename "mem_bar" to "ram_bar" throughout.

In PCI, a "Memory BAR" is any BAR that maps memory space (as opposed to
I/O space), which is nearly every BAR, including ones full of device
registers. What this helper is actually looking for is a BAR backed by
RAM that can be read and written like ordinary memory, so "mem_bar"
reads like it would match much more than it does.

(I'm the one who originally suggested the name, sorry about that!)

> +	orig =3D READ_ONCE(*ptr);
> +	for (i =3D 0; i < ARRAY_SIZE(patterns); i++) {
> +		WRITE_ONCE(*ptr, patterns[i]);
> +		if (READ_ONCE(*ptr) !=3D patterns[i]) {

Use readl() / writel() to access the BAR instead of READ_ONCE() /
WRITE_ONCE(), like the selftest drivers do for MMIO. Same for the BAR
accesses in the next patch.

> + * Return: true if a verified memory-backed BAR range was found, false
> + * otherwise.
> + */
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar)

Return 0 on success and a negative errno on failure (e.g. -ENOENT if no
matching BAR is found) instead of a bool. Use bool for functions that
check a condition, and int for functions that do something and can fail.
