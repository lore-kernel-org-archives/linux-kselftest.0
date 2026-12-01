Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152633;
	b=vAb90CSG7ZxBczBYl35hvw//kphAjEQwVMFpBSOiyryr+ScagvB8HkGnW/S8WlMhskRl
	 fF8mlp304URLwadKEzdwDrmsqpAo2XOpTznbNUVOupFc8DX6JtxwIpQ2wiGOhdE57vQ02
	 jYGLDhE8UdAp3IRuJbcpDg/1w203OEXSVPu7+JS2IitCsBHvKrCrpBPnuhajy0Zr8wIXG
	 MT25+mwu5TdnemFC/9NabsYA9VyTmsI9n95XIf+Z8uRJnJhj7EfwPGpa4AjbdpgYRvLew
	 /awPsJATn00hXIV14Xt2YMRHC1GYHsuvVbzXxzmYBuwv0DWkfiJNln7yEMMzLxj+Xnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
	b=POT34DROFQOCAe2jQIH8ugfGKSkibqtxDvGaa47uG6qCkmhrkBYxxtibAcIcHMU8pP6E
	 12oiQgieJ6m76S3bTLMJnZhPPxZe3EUk/E1kP8+Xg5WT6C6Ap3gezhNr/mvVbwbs4M+AS
	 nbHEZ4Yx3TqAi++A+1JMJUdjEABGD72+ySWPl9cu0M436NEMt2ZbYbxXcdQicYt4mASgL
	 GO+RS8FkMFpywJJkTU4vA2iy5WzbyoYUbSmw3thk29rYuoYGGHsKq5rClMuDBO0B8RPyn
	 njvoc1uBFX3w1UX+7uLAiV0tz5GporF3rCSWVhvi8sVSlVu9En+oGbF2y1pfxuVE1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnisEfVk;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A483606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 19:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A483606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnisEfVk
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5363316fa0cso127196301cf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 11:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152632; x=1796757432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
        b=xnisEfVkkr9Gbs59edGya1IfRC3fjLc3cgH8zG0gD/WME71n99eA2a4G+cjVSjmjom
         JiPn0CrMkIsiTryokRrKr9UFXo3HfKDH9Fam8zU9d7lnVKFCDiY69/iCaNfqdNggbhAI
         y6FrVNH0CSBYGGBABcyYRpRAA6Pix4mg+EH1esRE3NwHhj584ja9q5K/S1mLl1WQva8Z
         ZT3lElj+IVG1jourEDOpZTrmOHVjN43JPBSvhlavacf4NA7aL1hxLlRwDmHm73gJoqbd
         gpXi5JbsKdlrvBk7ZtJcJZDL3oJ11ogKvGl6ati9QkYR2gdttGYer2jQ0Z8y3AnF5zPl
         cBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152632; x=1796757432;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
        b=NyeLbS6emumiVcblSTWbqx0+hJ/4TdiiwGoANYHThfLccBP0jZ4ZWiyznvMzPSlVFR
         mkmKD+OjzkGK6zCNcPxxgvOKDSrsPmxrxRkjnL8FT3DkhyTArT8V9uJoab/kKA8GmjAE
         sEy2480ouwZIP14/lHf0mGaWflbDvWgGKE0whd0+1iQIJ09oHZIfWv9IbHxx7VhH2gRT
         KyL/QhdZ/tFfFXj06E3C7yE/nl0mPrKNetnBPi2V/fXrO0aimdM+eh0D0rwQJeSnVT+F
         loUUPbhCYwlDRfVThGl5xoyVfHFd8ILPJlqkIDvbZKJni6ZC/zz92c45A/dNiM0ENfhR
         csrg==
X-Forwarded-Encrypted: i=1; AL+hErELhbpkWXCzqjUgRo8Yjkn825YxU/Cx5OKd985T2Ko9teI7zsv4ZNiAj/me1FxUPrDNgiWBdFXc0Vd5Q8cTfkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9F3ozYyI0rZhPbCyPL58jnFd/QfWZQTpaEb/yvCCjloA7LZgmg
	MQYv3OeOg+FaqoD0lXUN6Nnx1kdn/aeAC3ekLSYI+aV8GYNb47m5hHRt
X-Gm-Gg: AZFdTZe3Nvgq04jXAfIfQOcRrAKQefoWALSILePRbw+rF7JgcxqCA6JA3f7x65rpkS0
	lguNC3Azy/tuPn9YAeh1QU8mJNNK1VsSqnjUzzc4ojJYi3QBjbqWv8g/FPanw9NaWUVmYXax6sx
	1h4rjjrprJqsJ7ZzBxcQXNSQKFng5CxDbL6AYkY31ZXgzhHa5vKbbkzp0ugNvW7HF2rKEwyAMud
	NCDBLPPfcAprww2ODb34BKWE8t+F3t+WL4w6UbRLlwy8vUsBhBvDdvAxLHBhtLKd/ecFLgfNhp5
	OTuo2TCytJKBP6M+SkWI/r5k0LhvEoRGvN3mIHHcjuXDFBExF0ana8E7upfIixn8GWJMItaucLL
	YdYbC19t2JqHu/SMIcc8CRMk4CCOTu10qrz7/S9aAPkAhzcfRVz2AS1mFUUrnTzjfAHEOse7YFK
	2foRYMtlcEIfgZbgeAzvviIRf3tfxtQWMJmGTysYrD72xva/OpmcK06F1IeGJY+cjxtXOb2vPox
	XB6DihkLoSRWCnaFlZp++8TcNoxxyBD5arZu484av25g+3rfD4KqLgLHDckYfqTAarmEv/1kVG7
	d1jW7Sy8ACbLUAVpAhgWBHKhN85KX70Pf0nn4iNXzLWhcViKAAFzlLTMJqobc1P6zcbc7uJ1qcF
	DgQ+E
X-Received: by 2002:ac8:6906:0:b0:535:2283:20a3 with SMTP id d75a77b69052e-55d76a1f731mr665960111cf.33.1796152632245;
        Tue, 01 Dec 2026 11:17:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2d1sm316147081cf.14.2026.12.01.11.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:17:11 -0800 (PST)
Date: Tue, 01 Dec 2026 22:17:09 +0300
Message-ID: <a899d2a344a82c437a1aadb81f2bfe96.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Xu Xin <xu.xin@linux.dev>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
In-Reply-To: <20261201071530.523346-1-xu.xin@linux.dev>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
 <20261201071530.523346-1-xu.xin@linux.dev>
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

Thanks.  v5 goes with the shorter message David proposed, "FOLL_FORCE write
not available", so the CONFIG hint is dropped:

https://lore.kernel.org/all/20261201191644.44219-1-ndokutovich@gmail.com/
