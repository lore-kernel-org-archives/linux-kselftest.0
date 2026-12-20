Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787645;
	b=yS5cdJ8czCGyJo6sAf6NZCPIGxKLnoq3fRm7ftttD7w1M64ZGOWP40LGoZOLAgaglIEs
	 ka/rGsAs59XftpZAKXrRY0MAEPTsiTqXjIz8AGfEpRcZm0QD2+5EHXF1YRNRUlQyn5dvq
	 WWPLwaW+f+DHCQkK88XypO8gUQayqCkUSzkSQwtOmBRdQwMc48mOEUfcv4XCViT6v1Jrd
	 Z5mKPPLaULdqMOKFAl8XUzmbOLQUwzKuI8zN6+wew3D24+o0LSEnypZVbSH9eejP4x3Wt
	 lBl5n04EWGrj0D95lRRJEQkiPBtzG2R9VAffTg+dB3hKGwjUOob5ElcCwbpPJ1JimIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=QPePGjpw9iN/06uiwwVm4+XHHfdxB0e0ZlyxArlPWL0SEK2g0463zkn5Ji4AFq5eX2TX
	 69hvTbyjjBXqsLpmmKDGELOLDt7yml9Y1+QVCBh8GhPq3pq60u3Gp+O8oXp3aAqpUT/ia
	 ECWKzHKljeMxmT0F2MTNd7Tq7rvlGqaJ9Mw6VCPIQZZOpRry0rGgIhca2aOTDtZM8nstI
	 FBks79mJVVC6yrRhBzXs8MrlgNfGfhw70pkiRyKYrGd+CZvNI1fVdIamMxOAdTHpCdio+
	 mjhuRdbRyfDNUbYvMMY0FR7NU08bsve2QZvGtmgyPyo/JeQswGIJ6aBgW8a5xikWyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA13606A685
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA13606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd81927addso27443635e9.2
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=HRixpeG5ptoy4V9/5JHLPg5M3Hq9X9qF+CsuPmo6G7/94Pz5UXjUwFLRAHs+MPTdZb
         9T3TY5jmBTh3uaSkEc8Ttd7v+yaS8SNHKR3GFectAp0+PNirpw1ha1aFEiJ1Bfq7cz0I
         2HE5A5X/o2MPFPKcHLiD3jdWlB4pEgorzDXB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=m/5SnAo3VFPiMqVXBcUT14o+VMb/Lr6wpqLGKJ0WtDvZ7wvkYqHQnLpG6yYK5PUjeQ
         h9y3BZDaH2C3b2/4jANGcme7DMEzg2HYEpwSzg8GZBL4Rs4D0PqMaoKr/Sp1oPaZQ+tZ
         TJDq6SffMLdf00AX7AJocV4hvcHyD9Y/6NAtwfRlowysLFWQZieFS2p8eHSLhgzX+Ycb
         EqN5Fn9KgM3IJKUTiXKe4aM62fRMRBqhi6cODozkNBymzS9Nyav/K79G5lkY0DHl7bjV
         uPKS+l0eDNiftL7Dim720JQinMhyIeTJ233NzQWtiVFo7EeGstCLih1n0gxJN1jtKgwq
         t8AQ==
X-Forwarded-Encrypted: i=1; AL+hErEwkd424Yo1XZ40Ndb5CF1RuH6yUYFlF486yclKLjMQY7QT8EQ3dGE6l8B0h7g2xqPTAaWXcVUJQy9qI0byKKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFryp9ITVvtn1yYvR1ks4kcOTHpeCxsQRK5qHmgwbTp1y/IcoHp
	cBOvDivw4zkD+Jy5OzFua8ASkt4fD0zwhhEjrx+6TwDHQyHpXCjHNA67/d9FR9nA0h0=
X-Gm-Gg: AZFdTZdVCmcxT3nstxMiHcQq2mGZ5itkpm/QQcPXe7n55v05ZdjyyhfWVpkdXh/Pl4/
	BL5oPC0LEOROenL1gA1UW/+qXMGYqbFsP6rIcLHvm87LTsfCcIc9nspoyNdIbVmjnaGd0P3ABaa
	9yl565zWKEbGii4DTYvQfoyC1UhYARDr2bjZume2f/bJW5ZQ+7WtHCtT7w/QQvkaUBoLU86xBmI
	Hdtw7itP+7pa+2sTFXJCzr3qLZ2AE8vg2y9m5mHfkpSoPZw9LaQbWSsX0nAiYETcQWPCWSI0Exh
	yFqMj63LdGoy9AceprWv0iQ+70tCh9whHcIFJTfmr42JXkUsaScYgqK70D1130b4zTkIqEMQIgU
	/F3uBOo6+1g06wwSMR2n5CRcGq6+e52FSnzBssWo/n6fMCzIxX7ZoOUQmITo5SmFIaWvF9I4p8b
	yM/Y+CAxPEQ5s8uJgDPhDW07xBE66mD4S9TYkwsxUbaXII5QSGAKBLzIBm6ejpI9dYAplU9rm4N
	ykIa49AqDHH1NZmKViH8Q6NCr0PDv1Zk6oHXweHRfvIzULQtjHuWHljiUS3/kzgglOpM7nQUyqp
	+uNpWu8ushly6W78df5HT61Ej5NITWSYyp9o/LkiJFBIQ8pUadhgaR+Xw+L/Ox8QJyh4fiet64L
	XH2fhsMV2xZOBd7shUgkFfhUoj3yFTVapJjFvM6qGqZbkhWWF3OAjkLy9JHnuvbo4MSkMxHcVw1
	OKA6NmMHTbJwrxZqWa9cEXoUgWMRd8k0ca1D4B7ayVkS1l9PmQCO1PUo/AcJzg1lwyKvnKtwKE0
	68Mx364dkcDBqY0OTrUE7LlURpvBvEeaN8wjQF6Zfg=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

