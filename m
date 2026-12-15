Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311089;
	b=CrB4nLj+rQtoE7zNE8FnSRwoUIGX4vZDkH0M//Eqkw4fpVZMCByJa4W/DHd8Cl/c4SET
	 wVBaaOzvyTiX+JnXZNIfMBafnHDHW4rckqMowJ4QeS3HCeDmAXNOcGQ8HfQRqbVFkbJ0S
	 kB0i6j1Pg1Qka4RCywVZgZuKJRdSI3V1WGkaSL4X+mFPqrnyRsHJMg63BseZvxSuTFvTA
	 K1kmAz1FZ6UlK+juNxMjiU/ZvQ9NUIQoSLSpaSHXiGu1QuOzGTmr7gylb0e798aO/X5/y
	 vP9Epd6C4Bi1zZx6AxgmPuC0ygVYotcLuiDmwBMWw+rdEkEMDtWZX7qfgKTrUqJhxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BL1pVkS+MT9c9DJs5QhIY+Pz9cV8RAffnNEMyJqs5Vk=;
	b=epGX1cgd4BLxKNUDhHfl3PQhz0qW+ajq2ogs3zzFtRTfpCcEEVa9Os9h/lX0zkS7WX0v
	 2iwp0ni+kL8S4HqhYsuvZW3N6LObXVI+dHuTBjKsTXa9awvYQrXqeWMwDUasbK8UtHBB0
	 iTG8/6+TvScSD+nQc5U9Z7hUuaacUalTDT3o5BeG2C9036MzrqvfDo/j9Uvd9ut23sDPG
	 deA/1W8L8Vui9NHsrmKdlCU15qYvU8ItszmXJN6Zz7fiqeu8iMLyR0NXCuugK4kWwLaW/
	 g/TpuDIp40+2zRV7i08dKFcnFNyvtr2KLXkb8lu2vYYggcCUoWuIPaJIGte4gU2Qyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtJLryyW;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B46B606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 05:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B46B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtJLryyW
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso144385a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 21:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311088; x=1797915888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BL1pVkS+MT9c9DJs5QhIY+Pz9cV8RAffnNEMyJqs5Vk=;
        b=HtJLryyWtU7XIRsnmg5fJhXXFq+PN3tSB265vfHyqnI8ZDok+nqevz/3c4WbG0rE/H
         +v58uIprKSBq4eAGA9Q8t3NyFitRcpJ3ER41n0Y6TztwfLM3We/U6zvleS7S/aATiALw
         3YmdiC+3FYl+O3/xF90IWgek4AKHM7BlM9hxOe//05PLug41kd56tFKXStsDaLyzcWub
         P8LwGhhtpvkDkqBHdfwNILd8yLUlYQudedcKMbsHQ54qlFu3ANfM8eRnpyBuFuuu3NPO
         Hz5omm+u3wd5b714qzxwu6JwOoxUx8mb99FnhCSv6tTJ6FSgr7B7kfbRazAGTzjg99OG
         CqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311088; x=1797915888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BL1pVkS+MT9c9DJs5QhIY+Pz9cV8RAffnNEMyJqs5Vk=;
        b=G/Um/le/jXZ8Irtnx4B+nOYF5DUmO9QohIh8pv63sIzjGGq11Ue8PIVZ3ed0uKVRGn
         bo0hsddez3paUFgca8kjlUO0ug/d7BYXrAXWLV6P0m6pVj4LNc+fqpY9fin3BYTVYF9X
         Gdhf1bss6OWYi0/SqwP5Lhq+eg+/SGAdA8fHnvuz74lxiVKSjZx9THF3eOJX2VMilHpY
         mFe4lp/+RSoA5f87bIT8TvUHa3RazchguxVcNcTeCs1YRsVEd2LrNdAKP6mtp/002oEb
         x5QWLIR7YMtUVeUeN4yguL1eQq9r8xCw60LV9HvUk7aqboK0LwECmjMN/xYQYNS8n4YD
         8YQw==
X-Forwarded-Encrypted: i=1; AL+hErE6NVvDfRUnVelvmGUTNncuBbkdMPvL3yC46RfaOwwQly6yK/UVgPu3D3VTAH1rw+kXMK9WBn6DeGMW/c3YpXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8wYoTs3IOZTLiihMRpMB6/KoNwJTEeO76TZSZ1oIuzw0akKdU
	BxdMsylsEI3JC8UpkHCmtkTflMK7nlsTBmRpy2o2vY7JM77v17xhLKu/
X-Gm-Gg: AZFdTZdGX5W+hJyGQHVILw2aCli+pxVm6bFTDb/kTymFbZlCb80w8Wx2aWAsjm5wQd9
	MM9zvLdPZM1ukxjlo40WCFY4B2c50mLZQfrJAKGY7vPZSV3/67g8e0D7Uro/kLiZiI8FNjPN/36
	AlW7aKPoBZz6jJH+90BeY1lQBtklpAMdT13fIRgEt1xMjeev5loxZXgidseap0I9QSD1RRW4+co
	9lNu5gTaELHUYacnSuR4oisU+vfY1AIDPKUOckc+PjUX0+S9hlvjaPyf+J5cTz72qAeiAwHARt3
	Hsdq6S6iQhIH1adhrdQO+T0cf5XZqcFRUrEz5mUUfb0NeB/lyAnpkvRf+A8fmyVjhy3aD3kyUuc
	A1o+kHOwzSRGI7EeWlEE4PJaxqUU4rSw9FbK0cTkr0+fF5yDAD3r2UoEntbUmoJNaIypnCsQ5Im
	wfLgOhXzI4S5NdJREnEE2D95gm9NBnuVq2/TPsebk0hwLazFgiJOBG9gETprYtfbKug9iK2XL15
	MxCZwR5C8Zlsj7eFztfzRyI32wmjB01GU6egLESQHwx25SEVG1N6nbMXGB8oQO4te9FuHgpr34v
	+vxkJjKntuszrTzR+K50LHul/VM+LrdqYoHL7JjScWWLoPA=
X-Received: by 2002:a17:90b:3ec8:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b931cfded8mr659556a91.28.1797311087839;
        Mon, 14 Dec 2026 21:04:47 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm5509115ad.29.2026.12.14.21.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:04:47 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	broonie@kernel.org,
	linux-kselftest@vger.kernel.org,
	caomingpei@gmail.com,
	alan.maguire@oracle.com,
	paul.houssel@orange.com,
	Ahmad Wicaksono <supersonix03@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH bpf-next 1/2] libbpf: Count modifier steps in btf_dedup_identical_types() depth
Date: Tue, 15 Dec 2026 12:02:54 +0700
Message-ID: <20261215050257.8235-2-supersonix03@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215050257.8235-1-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com>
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

btf_dedup_identical_types() takes a depth limit so that comparing two
type graphs cannot go on forever. For CONST, VOLATILE, RESTRICT, PTR,
TYPEDEF, FUNC and TYPE_TAG, however, it moves on to the referenced types
with "goto recur" and leaves the depth as it is. When both sides reach a
cycle made only of such types, the limit is never hit and btf__dedup()
does not return.

Since commit 3781413465df ("libbpf: Fix BTF dedup to support recursive
typedef definitions") dedup accepts such cycles: Go's "type P *P" gives
typedef P -> PTR -> P. Two copies of P, used by two copies of a struct
that dedup compares before the copies of P are merged, are enough to
reach this loop.

Take one step off the depth on that path too. Dedup then completes: the
copies of P are merged, and the two structs stay apart, as for any types
the structural comparison cannot prove identical.

Fixes: 62e23f183839 ("libbpf: Improve BTF dedup handling of "identical" BTF types")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/20260908170133.923D41F00A3D@smtp.kernel.org/
Signed-off-by: Ahmad Wicaksono <supersonix03@gmail.com>

---
 tools/lib/bpf/btf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db..671bbf9974 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -5191,6 +5191,7 @@ static bool btf_dedup_identical_types(struct btf_dedup *d, __u32 id1, __u32 id2,
 			return false;
 		id1 = t1->type;
 		id2 = t2->type;
+		depth--;
 		goto recur;
 	case BTF_KIND_ARRAY: {
 		struct btf_array *a1, *a2;
-- 
2.43.0

