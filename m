Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116022;
	b=TJW0FpZNRaJopyXD7XF/XxJ/A0KBhmeDotxqDiMvU08aiukKjAB4qtiUD3TeQMlem6nJ
	 2eSi/Gs916v6xlxNolGjssiTChIgq75IW9vNiCnZxtBAaM+gOW/tnvMuxazwA1GliEV0w
	 VsxGTtZnUUkOrb3S0tTOE4aZXjigekWP6Kab1ruluRyH5xfkSypZIzgrhQTU8A2sB6A0N
	 2hQ5gsRCeAjOIhpVt6W+U4H8Q0i/5RTI47iWBU1yNNwQp21v3x/BOa3ugjl2WseqgDpMU
	 jYjXc1sYFoMmEWaSfj2YWb+1YYnEBTHot9nsrx2UVq9TY/luMU5dYdMqYgmTFNq7Izw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
	b=CCuZd4eOnmS3csuD6ZXWgeFTN4tQ+bV7BFfmwYc4w3BzHqsDCL0u5J0JKV9rbq43s9el
	 fi4esFsQ+wp5kFxeVfZlxt6kIHpMFspArga5DUVy4IxTy/mk02rezxOgffZf5VRhT/tdX
	 kwA9uZbH8FWZtzuN6Yw0uSgmj9QbTf3kRZQfH7jasqsh8y+rL9RXPpd+7zJl9LKe49jpo
	 lFeL23fYHZh+LKb329XsOZK3oAWxrwIl/9Fz4AHjVpeKmGd09t667u0UqQr/aHpwSmAzM
	 bWlrfdNcs10SN16na0cdJSUahasUW3+v9A26fsnv+8JoUi40ibg2MWIo0nJ8EwQK8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kekl3hkh;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8C7606A327
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 09:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8C7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kekl3hkh
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11293518eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 01:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116021; x=1796720821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
        b=kekl3hkhkrc1kIu22aYLYOejWw6iBC2urQR/Q6mXbJ+TBzcXA4zIVqi9JgEiQxCq5Q
         OCvYlmlxwtDFFeCQGv7spn0oeoyx0rmsQlb50Npp95vGTbsRukK3bB6dbH+ld7Baffkl
         UFVfRf9y3Xr8XWoNFkTA19Le0jLMd/e2pFRtnoPnQm4vQaJdr1kdyCZ5Au8zaz6jQ2v1
         93v73Z8BSRaBsI/tw9DaPTTTF5hNEPy7vXOYATAYlFSa3pa827OiDw3VUC6KPCoV2geJ
         3TIGOVErP6MdKHTa3qF22SxPW5PoG6stwDgjUD4BgiA6GXDrjvN21k+Obo+z/bHeyMfk
         D++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116021; x=1796720821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
        b=fs+qTyvQICBz7idxiUZXZTquqf5NmEyX3LAMxegh0R9+Wz5AUgCSHpohji0ABEv12N
         syWLAAEOz8dhWohsbBoO7pviqBsQFa991H09/NjwL83Dh4oFTvQbPeVLGI52EJTRWj67
         ogCMk0GbZvZDe1iiDmgVRytb0ef1q6Uw2ShowG7reEUfn1JFY2rJJtoFZpeLaDStriWz
         186FjcELQ+dgYLpj2fX+HdWvLn9xA4WqfYL+S5EXYACuu8pvYUIVIXnX0Bh2olhMpdXT
         pCGjBq+qPZS67cpkFynmsnDkYQQpF3/lmpgRw7XnjHcTv4IY3me10IopW9VidMl1dAWZ
         pYEQ==
X-Forwarded-Encrypted: i=1; AL+hErFMlOpLtY/2HfKzR+oVKWV4OQ73ZavLNHkxpm/sahw3MUnqufXJwxoO8hSlvAn9AqGYPyNT3Qoh0IMJVQ6hgcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VQr3i+lKSDD/x56nOiMNa5kTP48gnzW6hJ3wpepMf5Zt3ZXye
	RTfSB+ZddtMBDzAzrYQgsV+nkpwsMTGCWK/bSZary4KEh8I92AdbJumd
X-Gm-Gg: AZFdTZdmV2FG6b5PftwcJyi2vKCN1t9SUIClJG4KAjS/pK1CgxuECf+gLRTSUFlZ6Hf
	Pq49qUmWEHMJWOYwzU+8yzrmIHKJ4RiFjFp6F+k/3mobXf/BbUbtFzFWXc8Uxv5H556b5nIZLQM
	BkPxt43+me2IWx/aVBWm6W2CPbTE7WGzcs8l5HKUmFFgYw5gLRpUIYgk0jcP2WLFSRnKTujLacs
	Hee8RIdA9yszwvgik4CkA9M9KrFrzCN6+kLiAqB3sqYLZCzN6aeBeMykI0O7RcKvDft8SVTSbix
	qCiffkeh1ssq3b+Oc7Cj494zIXaAMKRDWGTy/HDhEA8ZwMn+S2QwmLBBfG1d0rsVuV21R0aoYkY
	/nBrvvA3iIHDIBAlF1aZbNJtU+yhr0HkWT/c1kbFoRPkIYHoGB53iILrjGCvMCBJmehg7bAcV4C
	OB+YbJgYup57Ui+XiDUq1AFurU4Xssob0f3W59EI8oRhTLb0kDBwCsnMBycY2m1apc/7gNvlILs
	8Ko4R9RFwRJ5r+29QXrUrjfICuEuq8gpa+IOgXq/rXl0RvRRMMXLPqScqoALjOFMRmM2JgDrLaE
	i7jIQr/dbCKT9CLSq6XJ3wTiAbTWX9kVPfM+FSBSBA==
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr28450947eec.36.1796116021304;
        Tue, 01 Dec 2026 01:07:01 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm68131562eec.17.2026.12.01.01.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:00 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] KVM: selftests: Free the stats id string when no stats are defined
Date: Tue,  1 Dec 2026 14:36:32 +0530
Message-ID: <20261201090632.2482795-4-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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

stats_test() allocates the id string before it sanity checks the header,
then returns early if the kernel reports no stats descriptors. The normal
path frees id along with stats_desc and stats_data, but this return does
not, so the allocation is lost.

A goto would be wrong here: stats_desc and stats_data are still
uninitialised at this point, and the common exit path frees both. Free the
one live allocation instead.

Fixes: 0b45d58738cd ("KVM: selftests: Add selftest for KVM statistics data binary interface")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..89ae011ffae9 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -53,6 +53,7 @@ static void stats_test(int stats_fd)
 	/* Sanity check for other fields in header */
 	if (header.num_desc == 0) {
 		ksft_print_msg("No KVM stats defined!\n");
+		free(id);
 		return;
 	}
 	/*
-- 
2.54.0


