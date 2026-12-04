Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362985;
	b=wJDq0P/zZcsMwfdIZbcpyvRwgxDczShaNeTe1BJRkEUzx1Wv30eYOEfyarMInlk8Edc1
	 /47Z7y+on5HseHYudGMAIUYfITRRl126/FuvjHskU7g6ulU0wMiDn4XRMelSJdydPcTiv
	 mFzevKbWO0FHd+TsUkLhEhS5+/u1sja4YpfZ8vxaXcoD1uqkiUX6h8bubdt0NEpIQRe/v
	 h8fx8rWVITVyUgTHEAAsgaZe4vduotSxRj7Z3XCJ2+eaq2isuZaDgxZiJyP43oLGXKZAn
	 2V2wD19+9ReypOGR4yclom2IfPEtInoE6O29+boWyzlMCLIw82/jDmXn3X2HXf0eyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Rt2I0fx6FzJ5dL44tpg3RS7t5PVUotH1VZQu5kNG4tQ=;
	b=N1gXjfdJxsq0mtLl7OwTGgYQObi61EwbhL1cpJNrmpFPMxF8q6mnupYGNEj5yygeIg/I
	 lhw9CnD/Re3lwu0cde4k7n22K2jEnOygfVhu9EDnr7QlmhsLnyb+Uby1atkmAMqQOdCnP
	 3XtPQ049P7yxA8absfeCK8ZwKDj+BVz4aYUPhrM0HMUrDWf8BQKYv/ycm0ebu+UawGJ5U
	 MqJyPllWJY+dpwXdsticvETowdGPr4Dem7af23MksVE0Fb4iXc30dGgYFuvzKRM2dWypr
	 hKgcJLai3XJWFh+FaXQLEYuI2iPZY0FapxEVHK7IkW1jrcCfLz4OxuegHVhFvSMKnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLR8478U;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0921606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0921606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLR8478U
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14dd53363so1787875ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 21:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362984; x=1796967784; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rt2I0fx6FzJ5dL44tpg3RS7t5PVUotH1VZQu5kNG4tQ=;
        b=gLR8478UgsX9iuZfKkPl7lGRgeWnvG3MdO932wD0eBtjxypHrT5zJtNGBwRNJu4dbH
         5eAYdZGz/DnPIkaa3MYc4hzeYtRehf7leGURvJx+IzXFMsQcMlBvV4ylHkVOh3eNuQEx
         d7uBmv246IvbXdhXzW5QFp+D0huwRnSNwHf7ioF90S3kkEHYp99t2J/SAW4WZfABUVUC
         ItehUyhhJi4xsX8UQh0+ihNfOSLGSX2gv6taHTQt73q2nwRRSlkMFtPUp4Z2vYbXhRBB
         h6xpI9POCEW/5UfICl9qV2pYmZPh72q9ZMkuoTMfkSHbmsoulxr8e1kvBTlioqrUdJsU
         RuPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362984; x=1796967784;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rt2I0fx6FzJ5dL44tpg3RS7t5PVUotH1VZQu5kNG4tQ=;
        b=km/5ke1lmCeX8riYQF6djwYH+CXtgOK+zFGjrN2TscBSHjebuFBAe2PVnp6SipXmsi
         3iHqF4aCtzkN4Kc0B5xriWs7PCICOmPAESN2Pae9kzFs2/nSGQjGW3VZHMbs3UF25y3V
         zF8vXiPDyOo79lhKz6qJq1xC76WFaqNhQgyWpsZd2nonCgcuzcZ0Uti53uuVxaMsnDTk
         QqAwpohf8OQqe6SRPEAPZehxPDg2hV2TnhNeKYXjmMjN+3pv6GeoFW1jYPxhlvvRZ8TK
         rrI0lMj5XxFeQiJl7oYf51p2w0poUaJ01swXnKSmnLtckGvg68E1Xk0AMtdyECCBioQ0
         YilA==
X-Forwarded-Encrypted: i=1; AL+hErHLr8EaXxVGwuxswKukPzHqySjnt7UI8/ouExDb+SaXdQzVsZ43o7Tdanvqg5LC+oPLYunLTLjy9OD3JLch1L0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hu4GW45gYSqwLa+bkxeOYy7BAlv8YagGczODkW3oBdYcaxvZn
	MQkXGCBLktUy4t/3pVlmVrTMeUQKx6FlKtIok8Pm9DFI91xs3UzMRqu1
X-Gm-Gg: AZFdTZeXlBLOofwLdZGHogh3vtxTE662HaStu34/oC8MeMKZAeIE/igb54BXEPiYGzs
	BLtS3YWul4PWfTrHNs66Mn0kBV6TDmAJA+si7rxnCF7fzET1lj6N7vBCMMOZl0Fv0Lk6Fn/pFFh
	AaCSp6GOOj64mOMUqWdfOvoIIQOMj0aIN2AcRkg7l/s3vhuEjaKzFGA4+6kQ4nT6b6G6uqHlW7d
	TLVLPrmgsrLkxNVC08aa5K/OyBJ7imo75QabcyPOuB89+w21rva6+/X6lNazZtKfghat7T+oNI5
	77ZqZ7BV/HfvCYhepBeozHKW7QqsWGJkSsBgI5pVC0CJqvVz7iGpC4xePWT8ZJIMlDmeYGyiyR+
	oWrkAW/HEbcCXRtilLOKQBgjH2u4AgZuD2waJ53jKXnrLLqUlm4rbEq3QeSsDSKuc2vePi6/9FY
	AHj2mvfggAgkiGO3wb8X3XjLwXJ0vALit+p5SCCkTM/QF/bEG9XmySW+VNEERvL0AQ0j5Mhs0jc
	exXCqdgbyyxpjzczpKY3ejT6ZQ5PGl5WNeCK2RDpFpfK3gpV18SfRMynsJwrsnhHM0+y0YMS+fB
	NoLc4qbO6K3KMVhNyMHhHgM9so+hu5BciwyQ2CaMiLOddCb57d+NngP4o9dNvS3ycyVA32b8A6B
	1GuqII/02fbT+Ym4V3mmiMzOODTBnBRlXo+JQ380KJCTJCKG7zl+58/20qfnsbro=
X-Received: by 2002:a17:902:e541:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f1ba1abab3mr8900215ad.38.1796362984079;
        Thu, 03 Dec 2026 21:43:04 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:43:03 -0800 (PST)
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
Subject: Re: [PATCH 3/3] kunit: add tests for the test attribute API
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:32:25 +1100
Message-Id: <179636234581.129979.7584710169510763123.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com
In-Reply-To: <tencent_D9A4E7FB3D4158DF3F9D6426B095639EDA06@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_D9A4E7FB3D4158DF3F9D6426B095639EDA06@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:22 +0800 Miao Tianzhong wrote:

> +static int count_bits(int mask)

hweight32() already does this.

> +	{ ",", 0 },

kunit.filter=, used to fail with -EINVAL, and now it runs every test. Is
that intended?

> +static void module_desc(const struct module_case *param, char *desc)
> +{
> +	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->filter);
> +}

Four of these cases are named module=foo, so a failure doesn't show which
one it was. Same for some of the speed ones.

> +		kunit_print_attr(&suite, false, 0);

This prints nothing, since no attribute is set on the suite, and the test
has no expectations either. Maybe check the output, or drop it?

Thanks,
Aveline Noir
