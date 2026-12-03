Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327935;
	b=LT69nHZG4URo+KvDdBJGIPacdPWHHZBxMSXUCfB1pFI5YMU6Z8wwKnh8ZL+WowIxel2p
	 UB50a2wJBVx1Ul8B+AwoPMlGhb/tqKLwt6fHsi1BUpQE6P3uQJ9wEcOYP+oZQgD4jS2NE
	 XxYaeZdCBsgBVzJVy05k4DxjkBJd4ExAvllQiMdkhsfQcu2LQaCNVYk0LjP1NRR3FJbvz
	 c2ghrt8wUK6C5KvB5fcTjVMU5AKWHyqv+Z/+cjsJTY03KR0kCHGBqAAXq2Zb2G4LRqTd7
	 kTwR9q8v6wifwZF8pb/FV4G/eEcfw16qFX20YcaCCwoVRzsdmFy2B2wJrLRdZhGONTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
	b=qJbMr3EBDnzcUUTFsiRWCzyxx8n4wlZ4KXd2ZwspG+ggv0Z7qByI/sNfetMoqCePQar1
	 n1ye3LoRvipB8DckkQCnA5lLgAcRAOyqYnGbc8q/GM9bdTLyIkoMAJeDTsCSDVuwUHaFh
	 837zEExWqAz3WXEFcy5sphWJL894COTVhbj+9RAf8rHlM6eyoWu15Kxo8/5iQr8k7Mk9a
	 ToXzv/91VKRiqpNraMuLGIKOKyElIuvSaPCcjKiTx9inZBJBUPXTj98rSXLqJ65E5hHQJ
	 AB+rt3y7osFABdNIFu8I0GUYaou1XdoGwlif3+h4N2TRWzJrvgrgM9X61pGQ8q/vmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoGthnHJ;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2E4606A699
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 19:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2E4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoGthnHJ
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso289243c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 11:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327934; x=1796932734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
        b=XoGthnHJ2T3pThZuqR5EUpxKPXKDLVQ3+voWZF51JdC8xFJWUMzfR+61t3L+ETu+M4
         ek9QZJToRH1ZYYiQ6S7hmS8LYT94Ja561w+qjbt6mvEvCwCNfWLuCNzIPMw/hySfs/hf
         FShvgb69J0OtB/fzPwqUxyOw57wFv7TKycv1iNeQShI/N/lxtRuauejoRo2izfyb0W0X
         9bxHUTdpBw2eCNSdWFd0R6bQgcVDh5hcFN8QlqUPzvBsS47QLHECb9M7Bfymiey0zXD7
         FPPu3EJJUK+ptEwJ2HfgjstLfGMYv93gjxwJE0YZoqP8YVRiAt+sJ5poLDGNJRD9IxQt
         I93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327934; x=1796932734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
        b=Pjfdoug91LAOST+y+a6mA9PCcUAkshoDB3lT+fXLoecVmhjpNJU2bMG+pwU4Od6kUr
         dXn+jnHmbe0TGbIpJ5bInVtKVEu1ZfDiiJhaeyNlIQ9nopJ1nALYTXDvpzoDCXI01Yvh
         AHLHv4RMBUnmx33t0RymaArbRvZ8LiJu83J+LI0DyXTT4d4xbYScC5NL31o7bR+YZmxg
         Z8NMRUH5GlcK1ue/k7tF426W7SBDZrDJ1M3VrY09ax8uvYjDerKu67Aht+aaBtyO+7lZ
         ySMcEpOAA7soIs2O41f3qW4v9NhIZ50NAXm/OY0CvTyo0dbBnK8IjTy31u+pydG+hyjM
         DMFg==
X-Forwarded-Encrypted: i=1; AL+hErGI07txo2/Qv2RrpOM5gY5jUifPWOHy+tEqcOoI8uHKIyUD2uO8E8AEjH07IwOhE+6T71BwxvpugPkNHk/A+CU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kBPwfmcK/NlcHkHdsHp0ul08STc9xKQDh8Cp8zt562FXqvbiW
	ncalg2smwKPylXP0f5fMsRIg0WM53mf8VPi9A/kS5Lh1q0WxYrjzobR/
X-Gm-Gg: AZFdTZc841sBU4RFzEYNoMfgC7A+sV+ZNgFlfMSl+CMz1UmrXkcvlHH8c09jV+GW8LN
	qoBiO1yCqJhmDuw+w737vkJ0aziYKTHWIN14lpZScg8xTf9vrnfqaRvD+lRSdROjUSaP0/dYkXv
	UfIlepOjZBzSqQM6eDj9sKlZ3hiW4aKr05CKkwyvkPjc7sSzQPnhx54SM+4nc3WTJaAfKPK7cnd
	R9DQGkKf2D48ZHQBJWJTk9x+oniWP3WAAfaLH5u7fpb4el7QV1i7Bx8AmP/zMLVNKEMiXQDuVMK
	fB0POTHIAMll5eVKyLElUFChVhQ0y96BBL2/VlO5Ip6/FGxitn73WQG5rxwSDGIiBF3eFIqP+FN
	VZ9I8dfJWdHv1R60OYw1TZ6rfGL9RPxjshbHE3BMBi0aLLJYacaeuge1A4lWG7AIrbKgNTjr3dr
	JTp++snyCZmUIivoioHuJf3yL9W8qOVbk8zTSjBvNCEeFj928ALhDf+/Lhjy4Fys+7FOzXhWKNW
	mJtiUL0+RmpOq1rzEXa1k7+37Y91rgg+9JvLJ+sWpaqYUm+D6rZoLLJwhH+59O3OvUXwPKQJADr
	U5fjg9Oq7WUzKVtDQ4EtopnBRhZex0wuRUVF3kSEErlS9ZdvqnWjWaAXPa820OJ9rw==
X-Received: by 2002:a05:701b:2815:b0:1b5:22d1:1eb5 with SMTP id a92af1059eb24-1b55693615emr44330967c88.37.1796327934157;
        Thu, 03 Dec 2026 11:58:54 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/cgroup: Test partition switches after a sibling releases CPUs
Date: Thu,  3 Dec 2026 19:58:43 +0000
Message-ID: <20261203195843.187930-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
References: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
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

Add two cases each to TEST_MATRIX and REMOTE_TEST_MATRIX. A sibling
releases its exclusive CPUs 3-4, then a partition with cpuset.cpus 2-5
is switched from root to isolated or back. It should take CPUs 3-4 from
its parent, which leaves CPU 1 to the member cpusets next to it.

Without the previous patch, the parent keeps CPUs 3-4 and the new cases
fail.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 tools/testing/selftests/cgroup/test_cpuset_prs.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index 1397ec428c46..fb3d1440d1e8 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -440,6 +440,11 @@ TEST_MATRIX=(
 	" CX2-3:P1    .     .     C3  T:O2=0:O3=0:X  .     .      X3   0 XA1:|XB1:3 A1:P-1"
 	" CX2-3:P1   X3     .     C3  T:O2=0:O3=0:X  .     .      X3   0 XA1:|XA2:|XB1:3 A1:P-1"
 
+	# Switching a partition between root and isolated after a sibling
+	# released its exclusive CPUs takes those CPUs from the parent.
+	" C1-4:X3-4   .     .   C2-5:P1    X      .      .      P2   0 A1:1|B1:2-5 B1:P2 2-5"
+	" C1-4:X3-4   .     .   C2-5:P2    X      .      .      P1   0 A1:1|B1:2-5 B1:P1 ."
+
 	# A child cannot recover until its exclusive CPUs are available again.
 	" CX1-4:P1 CX3-4:P1 .     .     X1-2     .      .      .     0 A1:1-2|A2:1-2|XA2: A1:P1|A2:P-1"
 	" CX1-4:P1 CX3-4:P1 .     .  X1-2:X1-4   .      .      .     0 A1:1-2|A2:3-4|XA2:3-4 A1:P1|A2:P1"
@@ -712,6 +717,15 @@ REMOTE_TEST_MATRIX=(
 	"  CX2-3:T  .   C2-3:X2:P1  .       .       .  \
 	      .      .     X2-3    .       .       .     p1:1,4-7|c11:2-3 \
 							 p1:P0|c11:P1"
+	# Switching a remote partition between root and isolated after a
+	# sibling released its exclusive CPUs takes those CPUs from the top
+	# cpuset.
+	"  CX1-5     .    X3-4   C2-5:P1   .       .  \
+	      .      .     X       P2      .       .     p1:1|c11:1|c12:2-5 \
+							 p1:P0|c11:P0|c12:P2 2-5"
+	"  CX1-5     .    X3-4   C2-5:P2   .       .  \
+	      .      .     X       P1      .       .     p1:1|c11:1|c12:2-5 \
+							 p1:P0|c11:P0|c12:P1 ."
 )
 
 #
-- 
2.53.0

