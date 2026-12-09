Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828030;
	b=HPpuOvfcBH+NRnyMKu5gjeL+enxv/4tuhvBiTEQlM1QHsC98VBtMfgvCYcQBvZCN4HNI
	 /DdMQwt0q2/VJnClP8mqe8m7LORDgwlqGUhHaqtwZkAsGjuh0Vg6r+cciJGWkiQ6zYcLO
	 2WIqV20DllXhLsdi64xdmSGxezHkwu1kiy75exSGETWngw9MeZCB1vHrkp+hV5fvjgoOA
	 9z6fw34SKZ7eQor69Ym5Y0qQTRlO8Bp1eApf8B86APexQpPRXNUgnhlR2s05bfwJWWFzo
	 MlFtpAJ8IXi5jjm8eZ9oBjSc99XzHgiWIqhFJ0iJ6n44q6QC3DSsyIpfnlBD+C8tRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
	b=1osdfkP8PFaioRLsDeob9w9LN6Oy4eY3/0LPaOvyeuTWThOz0V1MEy3tcb5LeiesMXU3
	 amYUkZkfSp1Sjm6zNO3cZChdNPE5nwEZM0eUv5sr0TFvvk68IxSdjSNSgIlHSpy8yzMOE
	 5+n5Yu7qQpSB3110deTejKq98hVWIFNUEH7NTq02Y+DvGyT0/iNNtuTKTy18YYZn19xv8
	 zY7ARGGWWrSIXDYFcNmRszywSmcwloWI81sSpykWLk9rEgsHsfgSKTwywejhf9AH3UeZU
	 enZgyIxeyHbed9rC8At3Idb9UnJo8vctHmAyXFcwt27Vug/mxSwtROvHGIdBDhUOSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UlebZgrg;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC3B606ABBB
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC3B606ABBB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UlebZgrg
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1327756a12.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 06:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828028; x=1797432828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
        b=UlebZgrgwlxGUj9rOKqzcxT9dMyeQ05SXI40i+tOWyETCicNgHY9AeTlvfPml/QKRR
         HUKYUEo/3+r3/kgW46j+QQAXp0bpui3ifgdQDMyyTC6P8ElJ2osMS2z0tNNCUvLnpX1k
         6B81WCVJJ3FaBA593ecI29dOHrjAhVtq4cq3TcWs122Rps2MFtrFun12okyP4Bd7ZhJu
         K4vCxG1i6CKFS6eupCx95MfhZ/UzdlMd5qInS2Ic8N+bGHhcQ7pTymv775wCqlNVUdwz
         fSg96zYHDZainTylNlRa2+vPZmJZWgTGO4cd3ouwOYHSMjg2VVmL4NP0BfpJ6bjc/4PU
         CUGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828028; x=1797432828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
        b=Hn3tsGwjRlWenENYqM1IYtUfCy0tsoouaioEqYKzBHBH7xZdBY5Iwy4g+/P3y/FsqQ
         08dJTZVcn+Bmc5JyRUMTzxSkdEI7OFcKmQxUSHu874CYrlnjCGOP1LBKEM7RvNIM2Pd8
         k9BkahOMjccaKcL/EuTCY5t2fdAmgIqoP3DYHx1KyjKdDiet+ij10vr+ifND2DfoBykr
         ycoDYuazs130tVVF+a5qZJ3CG1ya5+uH5uFThH+WigpNGRjWgozTdcYimGYs0/GDZd8N
         SvZhoa8uZSQzXqQdkWLVoZqvxZbFie3HNPzX5TucGe02vFkm8d8EOgbyPqfAC1L2ESNt
         XjIg==
X-Forwarded-Encrypted: i=1; AL+hErFtnv4dJZGimT1ZaIBnOvZcJTWGq5FbE1T4QYLbmkqPLEO6zeXqt9vCVOefJkTHhvIh5U8Kz7VyN4rbzWZhs6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/9gdE641yOQigtnfWpP6uGZatwzLeWDJG+o+BTavsRooCZeRq
	9HT8qExuMBeFO6yVItQz/Ha1BF0DXRkgQ57WtWBzgRg/I57TT11mHd+BdDU0C78C074M
X-Gm-Gg: AZFdTZcUFGnZCjV83Q3DXYrtHxODl38OVdUbN3eQoY/rqm6yKG1KKsSzuYMVlcF4E/5
	54hoc28azIl5zCrybpWFiTwDs62fHVAMoZC4SAq476PO/E1YNXl1VGFBjCnmchn6Llp4IQXTQM8
	bjHmB5RKpYGsNvlSxaEl37wo63/MFkVlbRnTn1nJB0SuD1qn2ccJDfpGqGvF8xOE88MHD0+D3KC
	CAfXmtXSRUccoRRfyc0SBcCREhon7b9ZtarYHtR8qhHpJ5DJbBcx3Tqk8/ld18y9/UpTj47O+1E
	5YzQxfx9FCAJyDKanrmQ6pYJXaA8NsLgBEdOGwxVPo4FDLSsryzDYFTwHPvABBinsu2n7YfUx2d
	e+tbgfnUbP/nzjrBUjlPTILwPCmfroFNW/EOosR7hr4PrKnJ0fQWdKiJwmUX0zmZ1QQqOk5x6l4
	tnAan9wZbPOPJmUNhqMDaq3SnBJx3KoFlWjA0JiQ04R3Y3gmm3a6HZzK5qtXjGPknQg4NFRauH6
	avckXgtZtvC/jYspTBRzAlXivQNtII+LPIX95gQXZZwPU3RYDPOslELJCCEdjog1yxGWny95wDy
	4bZNcJJXC1+FZY1UyuMCjElKnNsDhMrNM2Ma9qHiRV/HPZH8iQIQ0+UBgOMm0vev2RSqf7qJO5g
	6UqbdTN/MBUw1hYTCJNKmH0OH
X-Received: by 2002:a05:6402:2747:b0:6bc:5f9e:cf0c with SMTP id 4fb4d7f45d1cf-6be65dfb3e5mr1783733a12.11.1796828028141;
        Wed, 09 Dec 2026 06:53:48 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:47 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	Serge Hallyn <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/3] fs: refuse IDs unmapped in the filesystem's user namespace on setattr
Date: Wed,  9 Dec 2026 15:52:02 +0100
Message-ID: <20261209145227.114323-3-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209145227.114323-1-alex@amutable.com>
References: <20261209145227.114323-1-alex@amutable.com>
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

Since b27c82e12965, chown on a mount without an idmapping no longer
checks that the new ids are mapped in the filesystem's user namespace.
Check it again, as fsuidgid_has_mapping() does on creation.

Fixes: b27c82e12965 ("attr: port attribute changes to new types")
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 include/linux/mnt_idmapping.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c2996..3c9a8bb2943f 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -152,7 +152,13 @@ static inline bool vfsuid_has_fsmapping(const struct mnt_idmap *idmap,
 					struct user_namespace *fs_userns,
 					vfsuid_t vfsuid)
 {
-	return uid_valid(from_vfsuid(idmap, fs_userns, vfsuid));
+	kuid_t kuid = from_vfsuid(idmap, fs_userns, vfsuid);
+
+	/*
+	 * Without an idmapping, from_vfsuid() does not look at @fs_userns.
+	 * See also fsuidgid_has_mapping().
+	 */
+	return uid_valid(kuid) && kuid_has_mapping(fs_userns, kuid);
 }
 
 static inline bool vfsuid_has_mapping(struct user_namespace *userns,
@@ -190,7 +196,13 @@ static inline bool vfsgid_has_fsmapping(const struct mnt_idmap *idmap,
 					struct user_namespace *fs_userns,
 					vfsgid_t vfsgid)
 {
-	return gid_valid(from_vfsgid(idmap, fs_userns, vfsgid));
+	kgid_t kgid = from_vfsgid(idmap, fs_userns, vfsgid);
+
+	/*
+	 * Without an idmapping, from_vfsgid() does not look at @fs_userns.
+	 * See also fsuidgid_has_mapping().
+	 */
+	return gid_valid(kgid) && kgid_has_mapping(fs_userns, kgid);
 }
 
 static inline bool vfsgid_has_mapping(struct user_namespace *userns,
-- 
2.47.3

