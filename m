Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272888;
	b=Jp886BDHJXYi7d/J/U8YHXlwOxDSoQ2hq4TjHnDV894m8XiBiqA61Rc26kgpIlo8q8qP
	 SYxX8H6I+vnD9FdKccRXNCq6NSpEVE1YaNywf+KWx0fYK9+cKZzNquQGrmKCZB4v6Vlvr
	 uapPpe2+l0Ah5IsjOKoJydPBXk/cNRmsPv6eaHA6QhL5toT6GhKJWSteiMhX7L/TO0Ye0
	 SwAZjZfRFKMz4aGRZ40G3L66x+vUdzdwMvRIh+4Wj37+8zIB1CI8KA4Z4KVgXdpW8KNBz
	 bnnSZYZUQTaZfoatVjTDY8gBBDm8GvuxtQOTtZGLQdKA1JwKQB6Zp4BBv9lZZdieGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
	b=QGPUTKiBfXbY/dNQ9D/HRZUrUkTHeBHE2gIJHdLbJQwPHhKOx12lrenTjUtG7GuIfets
	 ec1B5N3Ppbf7gIzMwD0zBuJtKNxWCDyXDzM0SYkCmH6Zq2tDJUM/pa+O28ScwLDvJEfky
	 ZSBT8/v5bTTTlOi0PJchysICJh+2GBBQFSWlG+v71vQ7nod7kxEqnxHuoyTuzUKVA6dI8
	 /hm+YUurixtMnqfEiB5wEzqKP1DJ5XT50Ru/m/SwL5QkHOfxJ2WfAIWaVumOlUSgUolTk
	 t3M/VbVcKHSY2tgdDhNq2BlnRcUIHjS5mHLUNkkr0RURg1z3gtMWfgFPZC/4YSn0YOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WArST/hI";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AF9606A322
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WArST/hI
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso25942315ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272886; x=1797877686; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=WArST/hIIomVjQzPo/LCFZnmPqsY8n1CaJD98bK2f3D4/FBjIg4AUNdcKJhf4S8W5J
         OZXAEEo2/DEc5Jmd9HIIfB6ZHF6fZeXY0Hi/1wdzKobkTVzauWrI1Q/pO6Q237XN9yPN
         q0QXKqTJpXhhBZd3vvPRLvA8kgH82vPnjMpOuJ8l/qvv0aC7QtEsJ32x6NWYf5BG85qa
         +jSDrNDOGxhMN60SqtQeF4QpCBN/pQS8kHus1agtydWhjhOgYYSVNOKdrpJBPZ+KcUck
         /3GdcSrJLoFb4TjISQlBNmKMaRiDL6/7K5tsCr+qNwWZqtJQmufyqhBfkjrrH98/6osc
         oOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272886; x=1797877686;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=jTzftBWyRrSVem9dPre4GbIQspedQvatqbku1CZw7Bnd/7ew8UbpRnmj0YgXEDaBvl
         BdCKQ2qg4F72I9MxjFp4O+em85jFMhwaLxi2nlWcI8Mjwt9y2vAKwSayyeGhanNEmfeJ
         0JWom2G+oliOlNSU4MGMGDKPIoOdFln4KRgfGh0H7WroZRQwz5jpnZutw1dwbSZJwMWn
         4wQpO1LWzr6CqcYWO9hJePyidRK56Rt/HybFLfC8kcCsoOqxBzFVMci4nlbPp8zTRHZF
         TurxCUyTKY9hajnC0OjBe4oD0A3ahOnac1e0zjrmsj5GOiqdJ4OxXIBm9y/bIIHsMV0f
         Yqnw==
X-Forwarded-Encrypted: i=1; AL+hErEK8vWldk14J8fgwFZ551+X2CvgLmJWWZA+jvHJqKEMXsWlzuzHA2S7ohT1uCdNTygLPDKTH9K4JcO8MsCp6DE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U3lSMoNRy8IybK13AmdPwKsJtavNAJSHGNAOpi0MAQuI/evbz
	ghoM6CsZYWkeSXFRqarST5jGsDvj/bZu18VeQz6Q/4CK/b1Au6IIjUF+
X-Gm-Gg: AZFdTZcpgxLy6JNBIsrCVIIS47LpwgaOe+j5bxKaF6KYcaWu7JzTW1WfVq4F1DyRa2Q
	YNlPnzIodkde98zXx4O01jWq0jm6D9PCJ3Wq4oGRKBQrFCB+qXsy/RhX7JhdcQqhgZ5xg1MuM7f
	2iev6S3x6am2ZjV1FyPVubOYxh20Wq3NpyIiT9aEfwSXWR2+7P858o9tSg/01Z9Y+vyvYN2bpiN
	9MfAjoRF5A0Etqh/fqsJg7ZpSbF1FDbw425Tv/PYQK5dgGhjlZ8mlbiIbVbV1Oe/KeI2Bx1hIJN
	f8UGQKz9dLkwkzfLltsU+/UXbFV9UzJfsbPCJlGQIM7ghEI2tzyigsmd3kf8D7psd5LIyjyH7Ea
	FXtTG6syGVceCsLitPGCE74jERSXZ6Db5E9D9XOFs9dAEG9o8jLdeh6W6jflNTVpNWAL/2Lu680
	5sNlPPzb3/8LtaYXPTWisKzfEQurbLQ0jpCC8K2zCXYiP63CXsa9oqz/a+ZxKpfjc/MlFByH9cA
	RNNXmYZIeQTm6ntXNSx60vwHHAWKKkuX6FuhP1r6hacWNKZmqa8AoimqhdQvCcFTO5xfQBwM1Sf
	LK+z5hcQQRt7bU3LXQ5gRKj3cvt8vMX9IpzzWq5i1Esu/sUVL3tf4TgAKhUvlWrqi/XkqQ7VZLS
	ojkeW4B9CeZ1DoQht+h0e9hk0yMNYQvVxFWNC+F51/bbrxs2sT9ILnXjstyyzDg==
X-Received: by 2002:a05:6a20:e210:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-422f456e630mr7548119637.51.1797272886431;
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157016.113.17343371785811521288.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>
In-Reply-To: <20261203153215.733163-3-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Arijit,

On Thu, 03 Dec 2026 07:32:14 -0800 SJ Park wrote:

> The filter compares the region age converted with the current
> aggregation interval, so it stays correct while the intervals change.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
