Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103581;
	b=dDmVpsqu4//ucx3P8GGS5QXrRPL25e0jNcn9UK6ZGDFx6obDx09mjY4Y4Iqyt9KyNnGu
	 0f/FYvzx9pGKr+MA3rAt0chTQGIZP/bClp9/je28Q9qA9EA5MZNy7YeotCs2TWLDdCkF/
	 pfchjkbMuyWuUeM3szB3wJm2+fIQ6ThAufnrIkJVN502D2EiqOZB46s0fi1WldmZACpU5
	 JNYCOnJDKnp1g4+cpnYaTtc4ACOeG8yG7mgm5Bl6R5blNt2Oq61hTkZil/6wZQh/9KPMH
	 bhsDW0VzYM10oqGORnqHrYgWPQ291aW6LJPuCKArRL6P3YWhPai02XISSDj4r5mk/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=UDck3bIehDxfAb7nj7IdXS4zcRwArOZMw1WQYYkfIGY=;
	b=4jBnsBFsWYDvFST0V3S1+H9/xqLXxqC13mYaRSRWMU7MQIsvygISq15ifSTwMzUIUiY+
	 OreUtm/2d3tab1PX2HonoyF+LF63vT61spAepDX6nU+QdrLS7/mZVatFYH3KNi+FEbaoh
	 V7qdRDxZX4eOgmMGehxdephDKLsdofrKxFxEgHyxTdqVEw8UoS8/W+/OazV8F2KYDztXf
	 fO+4mBKG9hJ7Vs6BdxuMvkRM+9ro9X8NSwANDoyHMpQKh2Rj3zCPID4Y23GyXewGXfESZ
	 MyZNCBtP0H7ZppMwQR+QZ7ZcOJ2vlTz7UndWwR5xzQyQpvXrfgTonfY5aMVcOk5pwXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xDT/HjSK";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05A8606A327
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 19:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05A8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDT/HjSK
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso27525985a.3
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 11:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103580; x=1797708380; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDck3bIehDxfAb7nj7IdXS4zcRwArOZMw1WQYYkfIGY=;
        b=xDT/HjSKEsdvgSEaYSDuM+TKxIzKtOTSgHEgx54V90E15u9giMlLOcnZS1mkJxgiYG
         RVgDS8LWm74uw/4uUxm9RvHqVy0ReCjXzC2mnEIiABCYyCtyt/H443iImyKFn9csS0bC
         0+uD48XxjrrttVXha+UfZ/WH+zUKZy91ZQnd7PA60ohcN2tjBEOz745TLUA0lAEji/GD
         YawgCszWKBuR1W/AM4b2ScdxUX41BkiCqbp9bREm4+xPBM4ceMUFchNurFm09l4HcDm2
         GfDDKjSUfWqrDTSn0hG9YkPSnZRay8Xt2yKUJyBX45DWXnWFUZ/Sv1BYnJg6dAXoJYx7
         J69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103580; x=1797708380;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UDck3bIehDxfAb7nj7IdXS4zcRwArOZMw1WQYYkfIGY=;
        b=aCp6jh0FItG+CYvFQ4HCIfJgjsUsu15E3mhCfXRm0ukGWN8oTb8xuoM1Lf2oghG0s9
         H+PBEAlVqmNlXR6Et0micMvj8Mu9Vsi0u2aelKy2MSViR2eWznjiH3T1d0jfT5UFnFgV
         n+UlRKJZ5+b9CsIoctJB8pc9w295WqBU6dOOk85ELT5FaRdzhdHTnRDUzt1YK3XPIdFF
         qU64cUd26XDW3quA2eSV1yuEZfSiTzQ2iKqXMjWGv41+s5Rb4g4B8vIFRMAiBsxrAfzq
         S0dExehTRSsqVTJy5HpXmmLtbbfFRezUbOCaPr7gPa+aGOL7IWmZ5RKcD4AGRGjuojET
         L47A==
X-Forwarded-Encrypted: i=1; AL+hErHS6T3kQh5oYwX6PhvRDNjxjq8Ka0YVqxAbYwu5dL4N8gX10X0iRzSeA89ScRm9WT4lKmFTxVlcZ1fuN2Lcpiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wyfMjcaj8dQTo/mAePBme9I1eAKwM+DCi2sYA7/FovxncYPG9
	Zpc5YoPPPxJh2T5axGRsRI0j3ED11YaXY9pQba1eVDUcWqtFFWXk/1djktmTJ6Yssg5Daw==
X-Gm-Gg: AZFdTZeRDSatsEMLdIpvIL1Un3UWt98EbTcVDJZnYolsE7zXzb3z/FGq9VDSIrV10aw
	/dq2EknvTd2zIlyZ5LFGJ8b07+5mvX8Vr7mNyUVdJCOOTgjMLJeL4aY6ljl/AbjS2xMnFr5wr34
	EyM6q9bwh8BVa6UYRfY3Zu5gP17UknjQyaVO2KUz/oePk0kfQyUqxUmI4Sn/xbdcBInHhpcizw2
	Rq9Sl/I+07d68SXDWZ4smKVGt4f6pBp1DVPjbVdP+Q2HxGGuhy9Wf+CLSX8nvxyzRfWOiplr/p7
	Vyn9x2vYr53XaBlpcAiO/Plz8Vh+zTSdZP5TKiq4l0bWydwQCWH5ktfbKDyrOu/zBUEVeS4FqxV
	py6gyRio+YGYa1lMfRv9QLcYx13rDjn3yMp9IlyCd/atKVMvPVpKk9RmHohSmU1cNzs1RzcJedt
	uiCi+OWAI5wEGzbafd/6KvSH/G50APuToj5V/O0aeLeuTq+l462skXjnTfpb6JniC4P1m9CXDXG
	HGW+QQrofVMXB197tfTpgA5lraiITiK3hW7RCNi2TTRd5IShh/kDJtjFRAK/YciZi+QH2JFrqVZ
	C1EtyfOQb5bTKFNcX3Vr91xfpSPug/DoBv6SkosqiLou7Lr5h+qZ64N8r/uvTKLM3MbfydmjnLY
	feRCe
X-Received: by 2002:a05:620a:3911:b0:949:73f3:843 with SMTP id af79cd13be357-94b003ad430mr368307485a.74.1797103579840;
        Sat, 12 Dec 2026 11:26:19 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b6a0ec08dsm8216385a.12.2026.12.12.11.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:26:19 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sat, 12 Dec 2026 22:26:17 +0300
Message-ID: <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
To: Muhammed Sariyildiz <asiyee994@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
In-Reply-To: <20261101194814.188536-1-asiyee994@gmail.com>
References: <20261101194814.188536-1-asiyee994@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Muhammed,

I reproduced the failure on 4ec72f133408 (mainline, after v7.4-rc6),
with the mm-nonmm-stable cleanup applied (the one that makes
dump_queue() return -ENOSYS and remove the queue before skipping).
CONFIG_CHECKPOINT_RESTORE was enabled, so the MSG_COPY path runs.

dump_queue() scans MSG_STAT over kernel queue-table indices 0..255.
With 300 queues already created the queue's index is above that range,
so the loop keeps the last msqid_ds it saw and the test fails:

  baseline:   not ok 1 Wrong message size: 15 (expected 0)
              not ok 2 Failed to check and destroy queue: -22
  + patch:    rc=0, no failures

IPC_STAT takes the queue id directly, which removes the failure. Your
patch still applies cleanly on top of the mm-nonmm-stable cleanup; if
you resend, this 300-queue setup reproduces the original bug and shows
the after-result.

Andrew is on Cc because the cleanup touching this function is in his
mm-nonmm-stable branch.

Thanks,
Nikolai Dokutovich
