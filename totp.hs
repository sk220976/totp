{-# LANGUAGE OverloadedStrings #-}
import Data.OTP
import Data.Time.Clock
import Data.ByteString.Base32 (decodeBase32)
import qualified Data.ByteString.Char8 as BS
import Data.Either (either)

main = do
    let    tsk = "TESTTESTTEST"
    curTime <- getCurrentTime

    -- Декодируем Base32 и обрабатываем результат
    let h32sResult = decodeBase32 tsk
    
    -- Используем either для обработки Either
    let theTOTP = either 
                    (\err -> error $ "Ошибка декодирования Base32: " ++ show err)
                    (\secret -> totp SHA1 secret curTime 30 6)
                    h32sResult
    
    print theTOTP
