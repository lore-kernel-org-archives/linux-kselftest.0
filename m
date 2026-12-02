Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245475;
	b=DNr4OCCqMj8Ws3ZCCELh3fx8Fnm9wJztzVxTX0XHz97oIrb9msDjacowaBQ1OayDm/kI
	 K7R8IffRD0NkSsLgTuAq0mSSUbB71DGC5AJ8LDXVFq0NlBFfb4D/cAcJRdRTz+dNBiMqV
	 3UL90cVRVORhLcANOC+XKhcIKOiODDxV+KFsLd/ZClHDUM0yuJr8eaROrFv8u+tjEgiwl
	 v/4O7WblkxCBFSx73NVH4PNsayMe0jaZ9aILr/3gTdtrFa5Jk8ynfMw0B3gcEQ9fwR7Gi
	 SFJD2ZtEuF8PwijJElKmdgT7BQqUcgDdPQjt5aV21qKR9enP6lQ7+KxGCOivP4Ksgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
	b=Xh2eJGt6gJQsVNfLwxL7J4BP6bVLJR4E1ZkL9OckK4UOPBWjUNrd2SzzQfJjhfK1/ZnP
	 KonaHGjoHJl/hsaKxrrYqySpszQcKsONMNhWBvy6VD6ehZ8WVI2dacsmKK5J45w2Mangd
	 gk5we6DMI4VJ24Hw4lHx/yNAJmmyrthWgRpVlm2UB3rUVPwjACWInZuEMnNyopYANClQS
	 zF8qA6Mq0lOx8OSy3XwFBZh6InE9fOu4RHzfQZPsSyAnabWeigiyGUcdyB1SEc3eqJDiW
	 6vTcuyhNW6eVKgjZldtjDX0Zh1lOoOVnZ5BVTWDhtEK9F6CkU0Vu62UnnJN05bxiVXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnYKk1je;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1830C60A261A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 21:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1830C60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnYKk1je
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4fb73e868aaso14867441b6e.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245474; x=1796850274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=OnYKk1je+LfW72k04CFbnIdfauitkgC3AZtdbsmIJyyaidE2mjYkSvvpCtyNrqsCGl
         ONm0PQBRBEkzkakGNcpc1pWKKoQ5IK511AMTBcV4rgd95LMTBX5s3OPxho3AYL6CV9ZO
         399PKWvYfATMexXc1EUs4TMjve1kySuITOdp4lD1ucPTRHkQqwlb6I9WGRatZ4Q7L/Rc
         cphQRoNA2Z3S73njopRCymevui1rx0FpL2iGeqjRnJx8chpU2OZ70yzTFDEr5e7o52Xb
         vSss0LXqidKbUTfG7R/kC9/gWhO/kc5BzrhM26iYdpZcwstzJiwDcB9dnJfojrErKgL/
         T/iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245474; x=1796850274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=KOqEWb1ZaNyvHMptf2AyZoFKmD2aouskJY4EP9Yn19GPz2OdypB5f3XIH548Y2sZe7
         RzhSQbhKG0HYJTQorhSpbykKmYUY+PI9fY0k+jt8P7a/YUxP/npPQmkX2rQZAZ7YVhpK
         OV9EoH30poZOQGRgxpcD3NwbSBAZk2cpyY0IUuJBcyLrII3xeufqkqsIoDXJK+v71L+h
         s8gI9jvXs8oaWtb9Ga3v2V2D4x8o7lvK7+7wGLa8w0deQpfzVWy/l4Rn0AipJUlXlhJU
         yLV0cBQ7bFgiBavU3jyiiwbUT0mBhbtwNIOc3bmivq9MC9fIvtlVKn0O+zHomIACW/zI
         KDpA==
X-Forwarded-Encrypted: i=1; AL+hErFG72PuSEMGoWS5SmW+fCglZLhDNlOmvSA0pwmXXlj9t4lo6YWn9QBxPOSpXEcOLY/Ur1w/EgWLTmd7HkLWqDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LXccuOPRF4h0wlwi+ztzfG4jW29v3YjM4zrGgJ3hIoxBVTc3N
	9tKq9EGBn7crUFYKwTsMgrDP56onhGS/1NUZ4Dsm9ws50BCOlly8GEgph2OEZbcqczWB4PqS9p7
	10o9hUGgPaQ==
X-Received: from iouw21.prod.google.com ([2002:a05:6602:355:b0:9c3:a521:d29a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:22e0:10b0:4e6:db9c:9a7c
 with SMTP id 5614622812f47-57e62ffbb39mr17194557b6e.63.1796245473893; Wed, 02
 Dec 2026 13:04:33 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:59 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-10-bgardon@google.com>
Subject: [PATCH bpf-next v4 09/17] selftests/bpf: Enable CONFIG_PSI
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/

 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..36651bf5533c 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -121,6 +121,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.56.1.911.g883d8bcb20-goog

