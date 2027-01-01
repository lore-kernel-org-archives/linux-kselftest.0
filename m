Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835405;
	b=yBrJn69R7aWStDUNCXYFMBAqlU5wrOeB3MKKeClGvZSofpxwEbRb+uMzbqPEgPmEY9D7
	 BYGXVSDBgIJlDrU9MnRI9JLg9dQU8m+Nt+KddDaeLp3HQ0HapVEKcYZHUocbejAen+4rK
	 gmMFmMFIw46M2laDzJ+MPG7Qyi5zdH8bq8Q6mjVt8wy9HvJzJuLhe1cUGDII5A1M2ACQ6
	 6ywYxI+OlpFuR+Bvn6BI/TkUdR7L2J6xZuR6BtGyEDmmyuvkrsfyucLI1swButvjMVrTf
	 XdIZWCFqs5i9MT/suSm5CUAMTOY6j19DFZrZAmWexzV4AsWIXkjlFncq5xMu3jaIJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835405;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=x9/UtxdoCmnpFLsP0awSjP0neZVJnc7fXD/FKkcUcIQ=;
	b=MdAPWS+O0FmwYbSsbJ9P9M9Qy8Q39b65kht4Hw009c16uORy6ZWbvavOM15uL662x+7z
	 9CUQAMaxDhSbfXxfLZOIyx+tX6WCovb9KswQR3lvZPZ5AmqAsyWFEbeJmYZTMDxeulA0h
	 AGNeuCJ/MX+Iwdw9qMXkHRfH2m5MEXjAESiwyM0LjHk1PE2J1SgPdqzRVOVQV+dsm4ELK
	 4hDFUL6C3Wd8bs06UYYocJazbgWkzmP3PCCDAzQbedb7j5bymWGiPWq4e6zA6elOTxys0
	 N/TRAA36YFYHsl3j2NKdNxEFw5IVlN8OK8qg/FKpPSvHpdlIZxwheSauMUQ51hvOxZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=PA5gwGur;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EE260A2607;
	Fri,  1 Jan 2027 20:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EE260A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=PA5gwGur
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835402; x=1799094602;
	bh=x9/UtxdoCmnpFLsP0awSjP0neZVJnc7fXD/FKkcUcIQ=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=PA5gwGurOdOTiEdWDhY6FBV0RK+4t9NqPMtNfQniTx/2RTbE21KMJF2iuD7WLthmE
	 3vsD2WR/L6zM97p9lkjOVsBQhHutTdmp2A+Qb3meliPpoetCGezR2+Y8oewdmr9x+y
	 XS9cq96poQPJqpYGQWVIYP7mtESapq1fxkc93EF7DlSSVM8xsXz/1XxhI6mYdmJVsq
	 nW/Xl70dkiPy8NE5P7hPZhkNQhqzrqTTNi/VEKnJE4Psd6aY2I3x1Aa+tYEMeTdkyl
	 4Yi6fY+JzlyeqUMUiFkLb3T1o8Iglf8ZdtVcHQcJG9H7HMUkYvLdajjHj92JzslzE9
	 AQ2aWqEBUu5nQ==
X-Pm-Submission-Id: 4k1FmR502xz1DDLf
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:03 +0100
Subject: [PATCH v3 04/12] KVM: x86/mmu: Move TDP A/D tracking type to SPTE
 bits 56-57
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-nested-sss-v3-4-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
In-Reply-To: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2833; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=GfCQ/5RUJWVLpzt0KdYGRcM3ibzoCJwGZdsOF2RndpQ=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAyzNHF5gzJpHHwa2/YO4HVP+4Mq61KNfrP+T
 5SL5Y1R4aSJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMswAKCRBgbnKEZUxr
 grNqEACOcZHIv6rHeyyxYlDWaQFMGpdoLCzUoQk9lE4W+iRhsQFXP343pgFL4vyMMGigJBCRbbw
 4uJLhv3y0qhBpCEh4iMQLj2tqYjw1vz/OsquypjvBpFFhRqgpL+LAXgRCw7ZCMEmcyNrCpVYdoP
 /Ho/pd3lAoCWe1GU4zv2qRHlptYBcdHeNwKKdvYzAxEIAjctzUTweBugFwaHudHko1mvbYal/vK
 +WsViXOLt16i6rNypxvbLSjupLzBtxEzGqJ4Wf8MnounZc+nMF5CGCptVQkcoFNqb+u3UCkN3bD
 uYz7JNbQEbeQENHlL3Ei2PyuYPHJTiKx14o+ljIWQTEPc2rhpYJRbr1s0Y6JqilS9yr8r5ODsVN
 f0OCNWdK93lqVncw8LznyX6+u+8lPxhc7fD7w1j6ItgXUSEgp0wCrAGb0ALXErh1WXLNaJb8h5r
 vcXU2CnmC9+6jS2WnQST2RdH5/IWnzyXqG9c/z1LuZ7Ozi9eQ+2K3w8DjGg0wvVK3+dlKGRFy8U
 JMymI8jegd21BxOlhorwMVtQ6f2/5Z8v3eJArSm/y0VgTwny4PUyQTyXr5sNl5YSyuBsU7YYqBN
 cPaMq8PR0jtf900WGKnpcfgNUdnmBJaxlsCCrdntrmH8NumzphtrDa36HEWij53gRyr/Y7okpas
 Gj/6aahEEZa3IOA==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Bits 60 and 61 of TDP SPTEs hold the type of A/D tracking.  If bit 7 of
the EPTP is set, the CPU uses bit 60 of an EPT leaf as the supervisor
shadow-stack permission (SDM Vol. 3C, 31.3.3.2).  KVM needs to set that
bit in shadow EPT SPTEs to support supervisor shadow-stack control for
nested EPT, so it cannot hold software state.

Move the A/D tracking type to bits 56 and 57, which are unused since
commit be4e45f360a2 ("KVM: x86/mmu: shuffle high bits of SPTEs in
preparation for MBEC").  The CPU ignores bit 56.  Bit 57 is "verify
guest paging" only if the guest-paging verification VM-execution
control is set, which KVM never does; bit 61 was in the same situation
with the sub-page write permission control.  The existing static
asserts against the host-writable, MMU-writable and access-tracking
bits still hold.

No functional change intended.

Tested-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/kvm/mmu/spte.h | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/mmu/spte.h b/arch/x86/kvm/mmu/spte.h
index a65bccb59c83..4d36678000f2 100644
--- a/arch/x86/kvm/mmu/spte.h
+++ b/arch/x86/kvm/mmu/spte.h
@@ -22,16 +22,19 @@
  * - bits 52, 54: saved X-R bits for access tracking when EPT does not have A/D
  * - bits 53 (EPT only): host writable
  * - bits 55 (EPT only): MMU-writable
- * - bits 56-59: unused
- * - bits 60-61: type of A/D tracking
+ * - bits 56-57: type of A/D tracking
+ * - bits 58-59, 61: unused
+ * - bit 60: the EPT supervisor shadow-stack page bit when EPTP[7] is set
  * - bits 62 (EPT only): saved XU bit for disabled AD
  */
 
 /*
  * TDP SPTES (more specifically, EPT SPTEs) may not have A/D bits, and may also
  * be restricted to using write-protection (for L2 when CPU dirty logging, i.e.
- * PML, is enabled).  Use bits 60 and 61 to hold the type of A/D tracking that
- * is must be employed for a given TDP SPTE.
+ * PML, is enabled).  Use bits 56 and 57 to hold the type of A/D tracking that
+ * must be employed for a given TDP SPTE.  Bit 57 is "verify guest paging"
+ * only if the guest-paging verification VM-execution control is set, which
+ * KVM never does.
  *
  * Note, the "enabled" mask must be '0', as bits 62:52 are _reserved_ for PAE
  * paging, including NPT PAE.  This scheme works because legacy shadow paging
@@ -39,7 +42,7 @@
  * TDP with CPU dirty logging (PML).  If NPT ever gains PML-like support, it
  * must be restricted to 64-bit KVM.
  */
-#define SPTE_TDP_AD_SHIFT		60
+#define SPTE_TDP_AD_SHIFT		56
 #define SPTE_TDP_AD_MASK		(3ULL << SPTE_TDP_AD_SHIFT)
 #define SPTE_TDP_AD_ENABLED		(0ULL << SPTE_TDP_AD_SHIFT)
 #define SPTE_TDP_AD_DISABLED		(1ULL << SPTE_TDP_AD_SHIFT)

-- 
2.53.0

