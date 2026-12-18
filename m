Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576098;
	b=aEeN1YyCD7KUMoUNdY9Fip18wT3DolJQtjEeYU77BSQzDVWydQh2PEB/1llLR7HujpRB
	 HBEBJuWm3pZebt1L+cGCHWZUY2yVjXu4zMOfL+g+PglhzyYjECvgPVgL/CjmSsEubyy5p
	 ng380WJ8vBZeZtrIwQzCYDVhE/hVhMzN4wI6PrNqL8mIrdVOvvTlN7DEPb5dsDyIK6hR1
	 3Wqb3gca9Zy+tkMVXZw3I3UxhL2ODPQT98jwg3NTOlUBOBRKe4jc0EbrRSFkG8R6+eKtM
	 nYcxIGoWbdxrvKhWP8KS/kN4iM4zL8dIUoPVvt4LzuQVMe/tt+yp9Z76bUmOGPvQgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
	b=AX5Q3c8MyzqYJt6nWuBOkQ/Khebomr/k3bStt4xD1VjBH1+1FWzmqL1GSfR6ipM7cNdj
	 bbPyk8HmDlGKOixe+MUJjzeusJTstcDHeM7rfoBKRrTNzrej/y2kRfLnijaBGInD+Qwxh
	 9TeWZrAtvWT6VWkwM0hcpzxiqFi3mc+0B9wt2P03oj3QxBYShYewQPPMMyFS8yWvWADs0
	 mEoY8BBnhGkX/x4SW2AyxhNrwB7RxomjkJUyI3qoSoGXJBskiwO6xIWc8WI/hhIUvecqG
	 N1ZjwaYbJtjxnvqfL5KrTJKxmPCOWWS7QLmRRr2Vw/es3pZq/2/1Xy2kHS6XwzPpDVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz6ztneu;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88214606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88214606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz6ztneu
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso3931647b3.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576098; x=1798180898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
        b=Kz6ztneuckZ8hFnyI7E0lv/TTHKKyu+P5xqNOhPNP7/qh1K34bqzsTkUin8/nhmbgT
         drMcau0N3SkOIbhySjSyjJPIbxTMztMWaKdy4TxCWFxd/wMrOYCVIkMn2z0KQa1yeycw
         o0zZ6pkpvd/9t8g+8ezL6Z9yCdsFh1iIK5GoGtJnJ7BNY+aFiC22ZTjFK7xVmwG94AHv
         TKiT8vMdfRW52ZswWGftzexx1UNBGTwv+1+Pw6v5DvVkEbghQ200V3YwgLI/+RdCpH5g
         JJlmCr5AtBXLj57eWzvTIel/5wyivmtc1KA16alDxoOsWx/aSRMIwa7Cr7Fuvumfu54J
         fKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576098; x=1798180898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
        b=HieMsc+o1Ci80njdULbo5BO/KjurKmGo3RMfP08W7o+kW5EZFCkVpkqgjDyRlWKd0H
         j3rzbD++QV9YAqU8jgu7txgOQncadxUB5/c7rkx4LBvdlLI3aXKmK3K8VRMDw4LmQhUo
         HhpcCFiSxG7WtZ+XcWK7gbGfXUVoPqLH1WdBAig+lE9M0T6nNW+g50qLDQFfnqtQjNMe
         RwBPGB9dzvHxCTYzIu41FWg6VQos7QdkjmaUjh/Q5MctKny4eLYNb4NKIdZKQNfQiZEG
         +1hvZ45/78YwG7NkdE9sGH3d9UE+0YpDjX84ZFGaB+gkVr0griMpvU25xwahEc6H3SdZ
         SJJw==
X-Forwarded-Encrypted: i=1; AL+hErGjIpzGW7fDJRm5c1v+jmu6pnJIgKTE7dAl5yQkbWVweGrvmTYnY382xjKnFsYB7rtXqhG95B2wwxUwHTKW00s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq+nIlG5pYnP4NVtYCeAkOrcVoCYva2QFNubbRKFgHHxG59zkV
	NGktnwY+sJ5oW3uPlH15S9CUoDV4sioWD9+QsNS3MU709W6bgKapFFY=
X-Gm-Gg: AZFdTZeO/UY4wXCclIuZbj8TnFtDWMM8iqSKqDFjAClCdrDfJXrGp5IxjEEBDGBnHvo
	r1kfVuB7GFSunA4IHpDzcOiSlTTNIa2xD0l2hE2Hd18r4w7O3hZwvWewLD4Q8QeM5xB8WmPRdjn
	G3cjz7RwLVbkLaRKSoJBKuKYf1QVT+NIH//RzV9ew+PwK5L1/ZxBARtHhoWM3VEEisonqAlv37d
	2ue3ek3N1ORsCgQ2kOnb7EbK3XD392r/6FseTSvnvVGfUqQQ2xKmL9O4F96JnXzlx6E/RIGV3MU
	GYZ0ESdVCVanrXSCyplZOQBrBv2/oiM7TAupHPh6qaHOHsktphUN068/Qaqmid4CBFo5NVfUqp6
	d7vxFVDSq86UZyJvbGtJ+JOtN4dIybygyTS3xIuehicRR7I7T+0EcrWgD+Q1WuvAjpuvYvbh6pu
	XwdXQpsBP7gA77IsJtzxAWAWQTy2b4q7DRQXRQPHSiNfz9UBkerkroiTZ5mD4c3c69c62pd2SLd
	SzIKM8UvmSW/KOEdUsI14sq0ECRX+iBbwYAu76uOiOVHUA+sGHIpM/Zvr5BOHICtjJkAOZ+IGs1
	J3Q+YGQG6WNFBswCXsZIh8q5Z/P9mCm57yPorl5m0mdM0bsw3rZ8zoViFiw8xhBCSmh/yTzcrFv
	SXA9iKSmeLxiH1mERPau4SRJJ1EqJ+FRebr8K8S0=
X-Received: by 2002:a05:690c:e650:20b0:8b4:f787:a127 with SMTP id 00721157ae682-8b7d8a327c8mr13716797b3.69.1797576097668;
        Thu, 17 Dec 2026 22:41:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm24967807b3.4.2026.12.17.22.41.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:36 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 22:41:35 -0800
Message-ID: <20261218064135.52649-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218020213.182489-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-2-ravis.opensrc@gmail.com> <20261218020213.182489-1-sj@kernel.org>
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

The intention was to see how often submissions are rejected with
-EBUSY due to queue lock contention from the new in-kernel
producer path, as a debug source while tuning that path.

That said, user-space producers already see -EBUSY, and in-kernel
producers can track their own busy count, so a dedicated ABI is
not needed. I will drop this patch in v2.

Thanks,
Ravi
