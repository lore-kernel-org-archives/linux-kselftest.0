Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796813117;
	b=kdrpaORUVQ+KAp/K9I62hoVQMftGD85Imp+f2yHTAFReiAwoqG3SKsp8Mq+WrZg6EdZZ
	 5vy0GRkm8vJbgHjUJPBrWDMuZ59kIatuWVPW+xiAhPmPf2Gk9ZvmRQ7UlABC1cHIDoMjv
	 Ksoc1Kn1b43JpmiZk7s49DLon39/EAmAVonCwfSnlgt/Vm14fiOLZqXKLQA6u47OkukVA
	 dsnA0rB33tOeizBDpbDkM3I6obFZrqgPrlHqlfo6XnFKu9Bzh4v4vv/N4trQ7cjOY+Nmb
	 QenbOhWlhmqpObpUM/ALKjuvVRJj+UzUmlep+mBo8qMqdE78tw7pX5K8gCpIZRljjvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813117;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=4wgiHdcYiNg5C0zWp7hkdzdHghB0aPHQS37JngtRbiU=;
	b=4mO6SXg2mEcS4uBPYKfvZ9c4CEdeOu2HhUqOOLXa1/Ay2xCNyTtvUL0O3IYy4g1d19kw
	 15mUC8Lsi62JSr6mI0WUPobsVfDvduoznmyb4OJ6AAXKax+x1TVu5E7k9LuojDZKP0SDr
	 0qnpkk1lgTUXTmvdpEKuK+lmkUMDzau49mEIKd2seJL+2hTo4ek4fTAFeb8JbKWwgMsJv
	 jSlBGvmaowYGJycKBE1MpmtDjxZXfYditT2T7gMSbpfFQXs4UW1w3GMB5Tn5z9xInnkkV
	 TiKw2rzNK2kWHQ2B5ozaQJaek8teYMdjwHM08ogtEeB8Q9yMjaNIkp6uHdNtZrID1AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=aKaYOnNO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4348C606A336;
	Wed,  9 Dec 2026 10:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4348C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=aKaYOnNO
ARC-Seal: i=1; a=rsa-sha256; t=1796813113; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=B5bViVESJYVzXnHAcAj/IPEWPpCtAEnJDQSlO3CbaDNhOMHR8PsyoYxM5ChM/66vdvOSV457SWqzmC6TAMCMLca50l/8smmajh5rHhLcZzoz1NQ5B2BJzX05bAOEt0MzxqrXR9GrR2NIHjk6pE41FOmIcYc9uPOQ1vVmAZ+kOso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796813113; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4wgiHdcYiNg5C0zWp7hkdzdHghB0aPHQS37JngtRbiU=; 
	b=EwJ8+ECvm/Bfxky00DFGlPfMhq/MyFM1FNty95zwAcNbY3UXbWcbUB/Ft5d1HgIIUD3tiMXeEZQxvgpTER04kMIE82b99zxFGJSOepB0mZSmSjOFXtuTpLebjqSg/rehR9dzmZbw371b/XD4jfofj7CRWKTSAdMLCOtB7/5FaPM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=aKaYOnNOcbnFZ88kmwlhrJ2JB/Z5xX7Ip0Borg4f2ko6i+F8PuBZ2Ao/2zE5PfrJtdSS3zfgR/sgoYUt8XEoPBi+HYaYwt/ltFlIWmPzsuZr6CCZv7UMDDsQxfzNN1IX7FCiEkApEasWpj+GiPaFcq0alFN/Z42xv6bZIX3YlEQ=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=4wgiHdcYiNg5C0zWp7hkdzdHghB0aPHQS37JngtRbiU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796813110558345.6927900247639;
	Wed, 9 Dec 2026 02:45:10 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: Christian Brauner <brauner@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Emanuele Rocca <emanuele.rocca@arm.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/pidfd: match pidfd_info padding to the UAPI
Date: Wed,  9 Dec 2026 18:44:51 +0800
Message-ID: <20261209104456.3286155-1-me@linux.beauty>
X-Mailer: git-send-email 2.52.0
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
X-ZohoMailClient: External

On i386, the selftest copy of struct pidfd_info places supported_mask
at offset 76 and is 84 bytes long. PIDFD_GET_INFO encodes that size in
the ioctl command. The kernel needs 88 bytes to return supported_mask,
so it clears PIDFD_INFO_SUPPORTED_MASK and both supported_mask tests
fail.

Add coredump_pad after coredump_code as in the UAPI definition. This
puts supported_mask at offset 80 even when __u64 has 4-byte alignment.

Fixes: 7aaa4915cb69 ("selftests: check pidfd_info->coredump_code correctness")
Signed-off-by: Li Chen <me@linux.beauty>
---
Codex helped draft the commit message and run the two supported_mask
tests with -m32 and -m64 on x86-64. Both tests passed in each build.

 tools/testing/selftests/pidfd/pidfd.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/pidfd/pidfd.h b/tools/testing/selftests/pidfd/pidfd.h
index cf146d3273348..0352439b71f07 100644
--- a/tools/testing/selftests/pidfd/pidfd.h
+++ b/tools/testing/selftests/pidfd/pidfd.h
@@ -215,6 +215,7 @@ struct pidfd_info {
 		__u32 coredump_mask;
 		__u32 coredump_signal;
 		__u32 coredump_code;
+		__u32 coredump_pad;
 	};
 	__u64 supported_mask;
 };

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
