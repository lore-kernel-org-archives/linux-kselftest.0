Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143359;
	b=vLsBw07QFqniofxjIRBpEHDVcUficPN5wkvaIU+DdcwBwGIWVlzCBpDqBfDURTZv85bB
	 I/RUlUlWtW575mYmWu9+FTzFi4ZpfoCXOQlOqjdk1Ukrh8E/eu2LOIxd+/RgImRPioiyj
	 N4OoG6Sei7hP/yfzvaZIKu8bDDsBzufji2i4P6qCKZo5DwKJ0ERrvu4Uii+1cvr8KGaAd
	 n5urRYQ3B/8UthmrvaBkEH3fOky3p7DmeVDowLyIjmAfRX/CAk+mgM8vOgz6E0rX70MmN
	 pMWEz4h8iH8P+FO+T0t0qTqc/mKcoAwKPy5R0f4+bfJBkN42gJmbWqoVqChzQWVyLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
	b=QZKbY3HDuq8VMOMu3t1QXtv8IBkfWehWswJKpbzlgXQWGkZjJ4RApFkqkohTn5WLFpvR
	 PqpAcxUkttQpUo3tHxpz0AWkgcBFhGT3rQxO8gHWvN5ye2Q1bAUdMwn+Bd7pLkq55G0gU
	 OQfTQqahYg8a8uHTE+tR/kGxkBETnejQaEvoWrurHbEjc5FmU9qM64uo7BSBnbLrXAq7K
	 +RQ5gtbR1ZOFZYGPQj/qgG5dNJdN/cIaHKGIlX9fIGxP6pdVwIKklKOPHyTkeOYg9d5gR
	 XlXaG2a2BW217G7FmmSgJwNF4aM+Hx7drYpig6MjznY/x++C5qZVZR6AjK657qZ5fGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8aGqP4h;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4B606A329
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 06:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE4B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8aGqP4h
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so418755a91.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 22:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143357; x=1797748157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
        b=L8aGqP4hFAFLA+jKiRKRrGo5JVZ08P4lWxI0vYlmOAbZWWsHWqaFMMNYuFaKUFMWPS
         q3RwYNt6rSZxQE7UPDz2zeXT1lHfPADwTd0T+3FaHIZJaXzRfN3GV6f50q70Txqf9ggl
         Z3S5SA1sUoS55ePT23eHmgkq2O0O6SWnrZB0kFcSpzPkNso9Nx8v91pSxaJA4LNNojQG
         q1lS2nUk5MZalD2OeTGRMp6ecw13NGRD4rmNrLA2rsg/pJqc28Ze9iwN20eA1dAN8SF+
         B/xD5i9einJ+XukTXtUuP/q5IEAEp4X7JftKHq3JE2pI7VA6IG46GiWjrL23aHrKsFVM
         qEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143357; x=1797748157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
        b=Xp1+Q+JRxV3DTWLqKyODkmqmWGWk55tTioveAEI2S27WsTLhSJyoS3bZ5fcgOkLZ15
         ajpLAAFcBIp61QloKRkZ2tkDEx++qG9dpe89hrHQ71VQbFmD5pHIw6l6bNjtwmC45fw1
         cwjmevuZEWoTk2TnspRO3ly4JtGLIQMdtzcQeFWxD+Fbc7/B5tkhK4UjBSuo85gZoOtU
         2Azm2KW4HgCIwanqNANbSsCsFircPWFreDGHSD24suLDyvwKcMizvrhE3LuYxxcMULIH
         p08PvPQs0CZv1loNJ/2QIf9+GL1fT0sQEOW6ktPoPAVkjYo3pwGlyIdR0W5QozDOtDf+
         Xb4g==
X-Forwarded-Encrypted: i=1; AL+hErFtND0GkLBl5c1am7p6Oy1M5EsMq3MbwM2mKyHQYi1C3Q6iVvAqQQznXCn6YMrerRnLs3EY52/VlKpJkpLu71Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmDuFSN3nkM/WmTMKFfs6X8oKYC0myv8rWLsV7Lz2Fg+g93yzg
	IKUsf4x8y6RBJVl0F/yFHGqbXjQmE/hYrfBQLim4DZWzqe3HP30i5YI10sXgqStuQV1IWXm+
X-Gm-Gg: AZFdTZdgWkiZZt4vaBLTJl9oy26eLwAL7xaRF2nGdAunENaylaE0kUJubOfT1CSufWb
	jHoctzhL42bFRVusQrUqydMWKNuP/p+d/fBXYFvZejWUGRMJaA1gTfwr/IS0WNAVmpmWntm7i7+
	K/qPEqsMskk3mucDDzQBm0UX/jYnpJXX53lVZ3LQAwIiiY52Ofa+Dz3aqFlr50pWOpJFyzy8Cu6
	XPDIWW7ddJERTkicA42WpmPTv2fLQj0jusOQy/2lzaavhH308HDilgViL5MeEIddL8vW6kn2Ukj
	PRXn8czJg3bbwXEucShSfNe3f4SKs65rIdHFze3M9xMHOG4Cno59k3By6IZkZXP0/q6umGKJXml
	bWqhWPfWLi++zayoWoBijN2SZ/sl9CCwNp/y9L0g716Z/BsL9JWDeZFdb4ryCTpMfPzjy5sOuWP
	uzHxOkGNm7BPcdTsNIYdBoxnUbbogrw40e3YQyA6TKFTEeNuAnti62IyoHuwjMJKv5XQuncvUJb
	qpHZZmQmJ59+qk96nfsx313Yctp1ZYpXYSewixW8aGM1GNLa9T6p0up2YOEuvYjBpTA9fu8XWIp
	jOM07ijwFmf/2Rs9ygJzj0wDZFYc5FHdCbtlWmJKNbY=
X-Received: by 2002:a17:90b:1e41:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b8e0638508mr2276486a91.19.1797143357429;
        Sat, 12 Dec 2026 22:29:17 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm10741531a91.12.2026.12.12.22.29.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:29:16 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/cgroup: Rebuild cgroup_util.o when its header changes
Date: Sun, 13 Dec 2026 14:28:59 +0800
Message-ID: <20261213062859.11815-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The shared cgroup_util.o rule tracks clone3_selftests.h but omits
cgroup_util.h, which cgroup_util.c includes directly. Editing that
header leaves the cgroup and sched_ext selftests using an old object
after an incremental build.

Add cgroup_util.h to the rule's regular prerequisites. After a header
edit, verify that the cgroup build recompiles cgroup_util.o and relinks
test_cpu, and that sched_ext recompiles the shared object. Verify that
a subsequent build with no edits does no work and that the KVM
shared-object target continues to rebuild when the header changes.

OpenAI Codex identified the missing dependency, drafted the fix and
changelog, and ran the build comparisons in an arm64 Linux container.

Fixes: 2c754a84ff16 ("cgroup: selftests: Move cgroup_util into its own library")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/testing/selftests/cgroup/lib/libcgroup.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/lib/libcgroup.mk b/tools/testing/selftests/cgroup/lib/libcgroup.mk
index bcf6fe251..34a9619a6 100644
--- a/tools/testing/selftests/cgroup/lib/libcgroup.mk
+++ b/tools/testing/selftests/cgroup/lib/libcgroup.mk
@@ -8,7 +8,8 @@ LIBCGROUP_O_DIRS := $(shell dirname $(LIBCGROUP_O) | uniq)
 
 CFLAGS += -I$(CGROUP_DIR)/lib/include
 
-EXTRA_HDRS := $(selfdir)/clone3/clone3_selftests.h
+EXTRA_HDRS := $(selfdir)/clone3/clone3_selftests.h \
+	      $(CGROUP_DIR)/lib/include/cgroup_util.h
 
 $(LIBCGROUP_O_DIRS):
 	mkdir -p $@

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

