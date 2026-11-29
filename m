Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925087;
	b=ZxWIvrzZCAOm3eOuFurD3EQvrqsG9Xc+o/9MkcRHB1EjQrrnFoS/NejYTRjB0gKHiO0U
	 of38Viu90O3OKGF2dSz/mp5AfYigCN1l3yFT6M7kmK1xKXNFntqVMn66HTRyLT9J3XCm6
	 WOpGBb02u46+M3ICOrTlaN+nEdTT5xBZeo5RaQRJ5xpdnoYNxEH8RAxhtLaoRGnb9CiqO
	 4MwD3MLPgRkdqg4v1+yGdWjudJk3DxFpSaXWEY1We7Ll9xNoCm+AsM0DlInIMMkiXeFhz
	 LjhVvfNCgG181GRmX4359TiC4cojfHzJLhZsROr8U/GkxFtcMFfGZy/X9OcULoFfcrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
	b=SMlT+t/aAts4QUV8si/k4ZUlYZxXX0JvuIqV1zsKlMmg5cH3d4XiyifvZUq4Ajfzsy3c
	 Rf7XrXrlR2Gljlrdyc1aRMz+ulkAezCoGxQxOkpKhys50WdLeDLKlAYZPKjw8QyA6lZDU
	 4e+wYzlhjUmySSWSMtUB7RCgDU2JXNkvmnaOuJ4+Ei1u83LMwNlP5NcVMsYjog18ei+vl
	 syvbs71y6AhOkc+9ezmSiS6MSGcp30mCO6hZ8Kc1BEUaK+UPBTxTC0OrydyXRlptQGvl3
	 soCj6lgt2oZRPHfx9Uv3lvb+lCv4I4upDBU4oon5Ana8/srXwLGfbP0xsB+WXVVCgVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/9BNWkJ";
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C49606A326
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C49606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/9BNWkJ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53664b4860bso102198621cf.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925086; x=1796529886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
        b=u/9BNWkJiVMYISTvLIxpGHzrxdVd0Q+yYzsH5f26qbDKFaRsHe1tdK/fqW0qZC2JQt
         44UZLS1LIr730dIE4QbyC8x7aXz8mfQRtia8LJF6Np9u/fyKrVthFp5uuJVyRd4h7zk0
         mlQmVqhIa6KM100QUTS/QurmEQbP3Qp6/8zFT47Xlm3QmmiX7tjrIMnaohW4sOvduWW7
         7X2uFebkSwHoqlbhw/hR00gsSYWM90LzqAQsRFrzbfWiH8U2QnFWXzZ3DBiYlefllfEd
         XY4LVPNUp2ay4+y0gFsZ+8XWZFhPshOBmkWD6GBSoVTU11BvqiRp5c8cBZAGbfQ0VHv5
         GUfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925086; x=1796529886;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
        b=VEiF9LBKlUoeH27QnCqxPeBPDSPS/+K+MEKE3QH/5SZDvd7PzjM6nQwu231px2rDiJ
         0x7FuRHPhGI/Y6N5HmRij23rnNMV5btQia/isURD7Y9O/V64Dfis89stSluJRVrzG0Nx
         I+N2zWvwfKE3XCNBvsSGDtRwB4PD717UFbYlSVEUMZpAA4sFMg6qcdw1vT9bb6iov9ss
         IsP7me30s2HMR3oasFWKD1m0FnuxvmiKTFsMjpBaB0rKmsIjb3cy0MQG7yttIdtg8iue
         cmsdkNnGCDLADDCqntj3MnjM3k7vVu4JY9raCT1zLgCrW1FNvb3WRwHEt3fnLo54I31L
         2AlA==
X-Forwarded-Encrypted: i=1; AL+hErHAZ0KAHVf3qPFAXRkjMx9Wy2vlFUshwo1ACnT/oP27mDuJKKPKmByXgHL+QiaPz7s2fasU5I4UF15xXTfSHhY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zllP6l+x6F5s/a+94lJR4eBWehA6m1AVtlVmA7SU3VMxGwyZV
	Fd5kGu2ZAwtEzWabfVkl3JdzHZlGtzfCTl60ayJn5n4y6ZvZkJQf2kWg
X-Gm-Gg: AZFdTZfJnGzUUYguw0p0MSCUQULcKZoPRfsgj1wbqA9G+Xfu3iD8Ul//9PxTu4wnLxi
	85+CLXqz51hwdyfDaOpYftPCFupVf9K2VMrwtaiO2zl5AHO3giCcoCSESMPfFA4OXAITsHhdPEa
	rhgB6scCrvW80e30CJDcJSCgrjJJVA+dJ5aiAylpKyB30hF1fyXyIGS+zlKOHJpMnId9RZtaQCM
	JJK9kV4pt/8zW7zj8MKl0Rqaw4luUe/wUzS9mhAu9tSfjk22g1d1wq5OmpAiU3b8NZez5y8cxdH
	J/EVE/TGkRZpXIu/jUNMHOw91wH8DO+8SQAX+inxQuoen555clAmgry+8+wKmI1ZIiX5/NPU6tK
	s0hSMOonGPaIadb+lFH1epQxn1kFcktuglzY+GYQHcuDNAmrLlJnaukEIoCLAQGjhKBfPEgWZxA
	v+BZ7sPmBifOyxCAxSg+6a00ObNgdRULLIvvKUVdfYM7gpjy8DOfRhPNBAYw/BNn0gN6sT3xrw+
	vjnBpu9615b6nobPRDCw7El+RcazjSM/mzkG34iHFspGw66EwNxDVg+7Kp3yYGiXaEdsvW2EHNm
	aELezxZ06JGAVnNdUSHFwZ0jpTWoecVZPqi5eRqvfAagk/znz/1Ql/ogcREPJGLss8mW2m11URq
	rjhzJ
X-Received: by 2002:ac8:5f50:0:b0:54f:783a:f8d2 with SMTP id d75a77b69052e-55d76aafd80mr567846611cf.62.1795925085686;
        Sat, 28 Nov 2026 20:04:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788506b0sm244175651cf.17.2026.11.28.20.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:04:45 -0800 (PST)
Date: Sun, 29 Nov 2026 07:04:43 +0300
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
Message-ID: <20261129040100.retract.37139-ndokutovich@gmail.com>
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
Content-Transfer-Encoding: 8bit

Sorry for the duplicate: this series was sent twice by mistake. The copy
that starts at <20261129040025.37113-1-ndokutovich@gmail.com> is the one to
look at; this thread is identical and can be ignored.
