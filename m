Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288765;
	b=dPhu6EUyCM5oQYRJ0lTdXhQE22jzMBk7R2UkemaukBIiRW6AGt7AZzCGsJ3o8W5DPE5h
	 rPJHZ44aUaAP+32nfvgjM5RLYVwvhalQ2lUuEZi8CkWU2sp36CJEae8+vVm2JtpkNe3ph
	 USpQXx//tRnh3KXg/19hoE3xm8BIfoLtColeGJY5KvpNmRtxFCzPjlzN4cy6DX2/Rbkmv
	 ylJGZ7YcXv2bKImOW53PDUHkEVd5/SuLdcYPluLiwkX/RIhlUrSaSVYyE/3lSfT+SUgBb
	 3nmGQqLSkdnY5T9oMmEeCm3VWqR6+m8Wp1JTps0RQisDN+VRbtQv/bBuWBc9KaUMj7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6oXjTukiNCQpZbrutxbotbR83IjRaZZvpw978F3YYYk=;
	b=QfDKuC55klCmExBYgCrTr9F6inavkJ7H4FBncWH65kc9BLnodDNGqyOl347ywz9hFW9E
	 /nIL+e4INzktlqdugKp4bqMOupdUaxDM3wRmvsu6kztssHp39a9Zr6/b9wcJnCnAmO48p
	 aD85qrIYrrXQjtB8DEtbLzDlk3SzhVRcMJrqyG7fI0DbDMkP03lUJ/e5IGwaRzm9zpoAW
	 TB7JgFWiDKiZGkfHTcXOf9J6lUpeJJUEyA6dQwqMXLGCTGP9gCVJqGbnu/YoOFkBC6My9
	 yToDNqL0lGrBhFQRXmpPC5fNG8wywJipsiFKiqQHUOesmu1nWi7s4Mb0jq+Q/vNtojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaUB9uS5;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031D4606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 12:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaUB9uS5
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb68461a86so476187a91.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 04:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288764; x=1798893564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6oXjTukiNCQpZbrutxbotbR83IjRaZZvpw978F3YYYk=;
        b=PaUB9uS5UgUrH7qQVJNgaUcTbJCFxxW37ReDD5qpsFLpUsgBw7JAAGmX1TMWYwJ8Rz
         Bjt/3ZcrV8BRUwMfKfJkeoGP6lBfkgWEBAEQOVzvLWzvPI3S3+5kYDTbDKEp0J1Le+QL
         HxLpDFu2Yfu4hiPqq51k07MWwm6TGYAWtnBb2zOx2re0h4lzYaqQH0cYthtvJQRSgYh4
         S2hvP/PIOZciksAzkF83E3KgUPGrJcYN1YzNqMfFaJF9ecvD/j+G3mXMokrYPam0VuDW
         ZV4Y+AAs6MxXelORgU2WjazCkvLZlmOCgGeakv0q1elgtEf+NiYz567GXg6UB5DjuXkp
         nuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288764; x=1798893564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6oXjTukiNCQpZbrutxbotbR83IjRaZZvpw978F3YYYk=;
        b=BrATbjtiMnnHPE/bSf8XF432O2yge/V+Dkjx4s97ZUPabS3vu1jLRXLEAXoov2ZixE
         ++68wz9KWeo2f/vQ4MxlccKscWoTN9iLBxpwO9zJ12cmqrqd3wWvOFPsxPq5jIHhVbBy
         azUdjtbNc6r4hobd2zaMtaILEZ1FMLfQ8WUvUoFsCzbCnr1dZmZrcSdUyP+Lz3ZIlxhw
         fzoJloTiJxUYoamdNFu7Bww7T68UVgV5Piniwvso5QxCYdztPoFMv6nzHnr1ixmtGy01
         3mz7j3TfI6FIPh94S5fEYvb1pj7pTwZK9hG4q3tsOjWXavocdwC1tTapx+iEicxi6al4
         gTKg==
X-Forwarded-Encrypted: i=1; AL+hErHqqrdMpLKDrjVgRGSOZfzL6Ht4QP65iyosaa4SnShUZEFrdqI7QTHtErxJHriiF7elJmdup+HM18we5i8+Qdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOQivahi9uOM1PeFQ33sSy8O43gyA5BGBrfK/A4op4vbXHV9t7
	PQLdwwNtWz9vSWCtzkt5tO8/8eKaaMWAzZI5jvnCOp700uhbPZPAkRh3
X-Gm-Gg: AZFdTZfWqMC6jvmtsX7IGXnQ4ccFhpPMOrZ9UTGHAQeOiffW/37xWI2EnqVFQ3sSymT
	zHz+JaudHeHqsrwrz/oM1+tWCTdPRNtRikNDFRYVSUobwe/KWtxzaDp3x/BEbsZ5sSmAkY9oQyY
	z43g0Lby31Y02xZVhjKFjZMtdTakniERtQDHlSOOAl/GuvQwu8fDz7isNl9jrJQVQUz7gItOnGk
	By4MWJrQXbjzStl7v6/Cw3x6x3caAwVd/gTutsp/lTZnx298+r9YspM+QOtcda6UX+BJ/vqpPSo
	fKGm0RdeyJ1jsSuUcaHZmKwWI1z+9dWFssUgrvY5ai9I5RsSAPkwWeg/jnIK540MXyfNkdHnP5i
	oAcfq93iNk1J1QuVoBov7IbgYEGELU1MBlRUL57hnOBbmQQzUAiTtM5LXCMlcYcyTD7zO5FwVtx
	UkqE/UdgwbshkE6DXhvYNkyZxVoORLSg7bABX6A2ByPcP6WnsJQs+pznWyY5nLOmchXZlMvQtLR
	CYZZlfwTQBUp3BFLMSOr9dCnQRNF537pohPhVqPtbuaL3cEdxc1ZGORiGdTrFz++mjhViGVPhYX
	spcSD/vhy+csDUusSV8IQwx10DXRifkplu6Tray7ODdkJF3koQtMa6daWSTjc9/Fh/2QfqB/ze1
	k
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3bbbaf64feamr20562990a91.2.1798288764344;
        Sat, 26 Dec 2026 04:39:24 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8849:acab:450d:a1db:9610:ffc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm11847905a91.1.2026.12.26.04.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:39:23 -0800 (PST)
From: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
Subject: [PATCH] KVM: selftests: Print effective kvm_max_vcpu_id after fallback
Date: Sat, 26 Dec 2026 18:09:11 +0530
Message-ID: <20261226123911.17553-1-ankur.agwl.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

If KVM_CAP_MAX_VCPU_ID is not supported, KVM_CAP_MAX_VCPUS is used as
fallback. However, pr_info() prints kvm_max_vcpu_id before the fallback
even runs, displaying incorrect value of kvm_max_vcpu_id.

The fallback is moved before pr_info() so the effective max vCPU ID
is printed.

Signed-off-by: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
---
 .../testing/selftests/kvm/kvm_create_max_vcpus.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/kvm/kvm_create_max_vcpus.c b/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
index 22279c638d06..851f97cb10ef 100644
--- a/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
+++ b/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
@@ -39,6 +39,14 @@ int main(int argc, char *argv[])
 	int kvm_max_vcpu_id = kvm_check_cap(KVM_CAP_MAX_VCPU_ID);
 	int kvm_max_vcpus = kvm_check_cap(KVM_CAP_MAX_VCPUS);
 
+	/*
+	 * Upstream KVM prior to 4.8 does not support KVM_CAP_MAX_VCPU_ID.
+	 * Userspace is supposed to use KVM_CAP_MAX_VCPUS as the maximum ID
+	 * in this case.
+	 */
+	if (!kvm_max_vcpu_id)
+		kvm_max_vcpu_id = kvm_max_vcpus;
+
 	/*
 	 * PowerPC's PAPR L0 does not guarantee KVM_CAP_MAX_VCPUS when running
 	 * on pseries LPAR (nested kvm-on-powervm).
@@ -50,14 +58,6 @@ int main(int argc, char *argv[])
 
 	kvm_set_files_rlimit(kvm_max_vcpus);
 
-	/*
-	 * Upstream KVM prior to 4.8 does not support KVM_CAP_MAX_VCPU_ID.
-	 * Userspace is supposed to use KVM_CAP_MAX_VCPUS as the maximum ID
-	 * in this case.
-	 */
-	if (!kvm_max_vcpu_id)
-		kvm_max_vcpu_id = kvm_max_vcpus;
-
 	TEST_ASSERT(kvm_max_vcpu_id >= kvm_max_vcpus,
 		    "KVM_MAX_VCPU_IDS (%d) must be at least as large as KVM_MAX_VCPUS (%d).",
 		    kvm_max_vcpu_id, kvm_max_vcpus);
-- 
2.47.3

